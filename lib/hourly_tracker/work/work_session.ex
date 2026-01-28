defmodule HourlyTracker.Work.WorkSession do
  use Ecto.Schema
  import Ecto.Changeset

  schema "work_sessions" do
    field :started_at, :utc_datetime
    field :ended_at, :utc_datetime
    field :duration_seconds, :integer
    field :status, :string
    field :intent_note, :string
    field :user_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(work_session, attrs) do
    work_session
    |> cast(attrs, [:started_at, :ended_at, :duration_seconds, :status, :intent_note, :user_id])
    |> validate_required([:started_at, :status, :intent_note, :user_id])
  end
end
