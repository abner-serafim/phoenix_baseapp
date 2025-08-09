defmodule Baseapp.Repo.Migrations.CreateUsersAndRoles do
  use Ecto.Migration

  def change do
    # Cria a tabela 'users'
    create table(:users) do
      add :email, :string, null: false
      add :password_hash, :string, null: false

      timestamps()
    end

    # Adiciona um índice único na coluna de email para garantir que não haja duplicatas
    create unique_index(:users, [:email])

    # Cria a tabela 'roles'
    create table(:roles) do
      add :name, :string, null: false
      add :permissions, :text, null: false

      timestamps()
    end

    # Adiciona um índice único no nome do papel
    create unique_index(:roles, [:name])

    # Cria a tabela pivot 'user_roles' para a relação many-to-many
    create table(:user_roles, primary_key: false) do
      add :user_id, references(:users, on_delete: :delete_all), null: false
      add :role_id, references(:roles, on_delete: :delete_all), null: false
    end

    # Adiciona um índice para otimizar a busca de papéis de um usuário
    create index(:user_roles, [:user_id])
  end
end
