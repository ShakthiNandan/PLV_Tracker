defmodule HourlyTracker.Repo.Migrations.CreateWorkSessions do
  use Ecto.Migration

  def change do
    create table(:work_sessions) do
      add :started_at, :utc_datetime
      add :ended_at, :utc_datetime
      add :duration_seconds, :integer
      add :status, :string
      add :intent_note, :text
      add :user_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:work_sessions, [:user_id])
  end
end
