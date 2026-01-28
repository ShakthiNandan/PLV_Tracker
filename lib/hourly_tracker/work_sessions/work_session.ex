defmodule HourlyTracker.WorkSessions.WorkSession do
  use Ecto.Schema
  import Ecto.Changeset

  schema "work_sessions" do
    field :started_at, :utc_datetime
    field :ended_at, :utc_datetime
    field :duration_seconds, :integer
    field :status, :string
    field :note, :string

    timestamps()
  end

  @required_fields [:started_at, :status]

  def changeset(work_session, attrs) do
    work_session
    |> cast(attrs, [
      :started_at,
      :ended_at,
      :duration_seconds,
      :status,
      :note
    ])
    |> validate_required(@required_fields)
  end
end
