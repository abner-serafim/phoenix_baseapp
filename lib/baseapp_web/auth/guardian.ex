# lib/baseapp_web/auth/guardian.ex

defmodule BaseappWeb.Auth.Guardian do
  use Guardian, otp_app: :baseapp

  alias Baseapp.Accounts

  # Esta função é chamada quando um token é verificado com sucesso.
  # Ela recebe as "claims" (dados) do token e deve retornar o usuário.
  def subject_for_token(%{id: id}, _claims) do
    # O "sub" (subject) do token será o ID do usuário.
    sub = to_string(id)
    {:ok, sub}
  end

  # Esta função é o inverso. Ela recebe o "sub" do token e deve
  # encontrar o recurso (o usuário) no banco de dados.
  def resource_from_claims(%{"sub" => id}) do
    case Accounts.get_user_by_id(id) do
      nil -> {:error, :resource_not_found}
      user -> {:ok, user}
    end
  end

  def resource_from_claims(_claims) do
    {:error, :no_resource_id}
  end
end
