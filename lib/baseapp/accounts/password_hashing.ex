# lib/baseapp/accounts/password_hashing.ex

defmodule Baseapp.Accounts.PasswordHashing do
  @moduledoc """
  Define o contrato para qualquer serviço de hashing de senhas.
  """

  @callback hash(plain_text_password :: String.t()) :: {:ok, String.t()} | {:error, any()}
  @callback verify(plain_text_password :: String.t(), hashed_password :: String.t()) :: boolean()
end
