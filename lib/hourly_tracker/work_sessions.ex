defmodule HourlyTracker.WorkSessions do
  import Ecto.Query, warn: false
  alias HourlyTracker.Repo
  alias HourlyTracker.WorkSessions.WorkSession

  @active "active"
  @completed "completed"

  # -----------------------------
  # Queries
  # -----------------------------

  def get_active_session do
    Repo.one(
      from ws in WorkSession,
        where: ws.status == ^@active,
        limit: 1
    )
  end

  def list_sessions_for_day(date \\ Date.utc_today()) do
    start_of_day =
      DateTime.new!(date, ~T[00:00:00], "Etc/UTC")

    end_of_day =
      DateTime.new!(date, ~T[23:59:59], "Etc/UTC")

    Repo.all(
      from ws in WorkSession,
        where:
          ws.started_at >= ^start_of_day and
            ws.started_at <= ^end_of_day,
        order_by: ws.started_at
    )
  end

  # -----------------------------
  # Commands
  # -----------------------------

  def clock_in(note) when is_binary(note) do
    case get_active_session() do
      nil ->
        %WorkSession{}
        |> WorkSession.changeset(%{
          started_at: DateTime.utc_now(),
          status: @active,
          note: note
        })
        |> Repo.insert()

      _existing ->
        {:error, :already_clocked_in}
    end
  end

  def clock_out(%WorkSession{} = session) do
    ended_at = DateTime.utc_now()
    duration = DateTime.diff(ended_at, session.started_at, :second)

    session
    |> WorkSession.changeset(%{
      ended_at: ended_at,
      duration_seconds: duration,
      status: @completed
    })
    |> Repo.update()
  end
end
