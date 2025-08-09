# lib/baseapp/accounts/bcrypt_hashing.ex

defmodule Baseapp.Accounts.BcryptHashing do
  @moduledoc """
  Implementação do serviço de hashing usando a biblioteca Bcrypt.
  """
  @behaviour Baseapp.Accounts.PasswordHashing

  # O @behaviour garante que este módulo cumpra o contrato que definimos.

  @impl Baseapp.Accounts.PasswordHashing
  def hash(plain_text_password) do
    {:ok, Bcrypt.hash_pwd_salt(plain_text_password)}
  end

  @impl Baseapp.Accounts.PasswordHashing
  def verify(plain_text_password, hashed_password) do
    Bcrypt.verify_pass(plain_text_password, hashed_password)
  end
end
