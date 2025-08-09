# lib/baseapp/accounts/role.ex
defmodule Baseapp.Accounts.Role do
  use Ecto.Schema
  import Ecto.Changeset

  schema "roles" do
    field :name, :string
    field :permissions, :map, default: %{} # O valor padrão é definido aqui!

    many_to_many :users, Baseapp.Accounts.User,
                 join_through: "user_roles",
                 on_replace: :delete

    timestamps()
  end

  @doc false
  def changeset(role, attrs) do
    role
    |> cast(attrs, [:name, :permissions])
    |> validate_required([:name, :permissions])
  end
end
