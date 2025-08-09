# lib/baseapp/accounts/user.ex
defmodule Baseapp.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  # Pega o módulo de serviço que configuramos no config.exs
  @hashing_service Application.compile_env!(:baseapp, :password_hashing_service)

  schema "users" do
    field :email, :string
    field :password_hash, :string

    # Campo virtual para receber a senha em texto plano
    field :password, :string, virtual: true

    many_to_many :roles, Baseapp.Accounts.Role,
                 join_through: "user_roles",
                 on_replace: :delete

    timestamps()
  end

  @doc false
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:email, :password])
    |> validate_required([:email, :password])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/, message: "deve ter um formato de e-mail válido")
    |> unique_constraint(:email)
    |> put_password_hash()
  end

  defp put_password_hash(changeset) do
    case changeset do
      %Ecto.Changeset{valid?: true, changes: %{password: password}} ->
        # Usa o nosso serviço para gerar o hash
        case @hashing_service.hash(password) do
          {:ok, hashed_password} ->
            put_change(changeset, :password_hash, hashed_password)

          {:error, _reason} ->
            add_error(changeset, :password, "não foi possível gerar o hash da senha")
        end

      _ ->
        changeset
    end
  end
end
