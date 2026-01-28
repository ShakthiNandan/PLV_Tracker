defmodule HourlyTracker.Work do
  @moduledoc """
  The Work context.
  """

  import Ecto.Query, warn: false
  alias HourlyTracker.Repo

  alias HourlyTracker.Work.WorkSession

  @doc """
  Returns the list of work_sessions.

  ## Examples

      iex> list_work_sessions()
      [%WorkSession{}, ...]

  """
  def list_work_sessions do
    Repo.all(WorkSession)
  end

  @doc """
  Gets a single work_session.

  Raises `Ecto.NoResultsError` if the Work session does not exist.

  ## Examples

      iex> get_work_session!(123)
      %WorkSession{}

      iex> get_work_session!(456)
      ** (Ecto.NoResultsError)

  """
  def get_work_session!(id), do: Repo.get!(WorkSession, id)

  @doc """
  Creates a work_session.

  ## Examples

      iex> create_work_session(%{field: value})
      {:ok, %WorkSession{}}

      iex> create_work_session(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_work_session(attrs) do
    %WorkSession{}
    |> WorkSession.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a work_session.

  ## Examples

      iex> update_work_session(work_session, %{field: new_value})
      {:ok, %WorkSession{}}

      iex> update_work_session(work_session, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_work_session(%WorkSession{} = work_session, attrs) do
    work_session
    |> WorkSession.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a work_session.

  ## Examples

      iex> delete_work_session(work_session)
      {:ok, %WorkSession{}}

      iex> delete_work_session(work_session)
      {:error, %Ecto.Changeset{}}

  """
  def delete_work_session(%WorkSession{} = work_session) do
    Repo.delete(work_session)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking work_session changes.

  ## Examples

      iex> change_work_session(work_session)
      %Ecto.Changeset{data: %WorkSession{}}

  """
  def change_work_session(%WorkSession{} = work_session, attrs \\ %{}) do
    WorkSession.changeset(work_session, attrs)
  end

  def get_active_session(user_id) do
    WorkSession
    |> where([w], w.user_id == ^user_id and w.status == "active")
    |> Repo.one()
  end

  def start_session(user_id, intent) do
    if get_active_session(user_id) do
      {:error, "You already have an active session."}
    else
      %WorkSession{}
      |> WorkSession.changeset(%{
        user_id: user_id,
        status: "active",
        intent_note: intent,
        started_at: DateTime.utc_now()
      })
      |> Repo.insert()
    end
  end

  def stop_session(user_id) do
    case get_active_session(user_id) do
      nil ->
        {:error, "No active session found."}

      session ->
        now = DateTime.utc_now()
        duration = DateTime.diff(now, session.started_at)

        session
        |> WorkSession.changeset(%{
          status: "completed",
          ended_at: now,
          duration_seconds: duration
        })
        |> Repo.update()
    end
  end

  def list_todays_sessions(user_id) do
    today_start = DateTime.utc_now() |> DateTime.to_date() |> DateTime.new!(~T[00:00:00])

    WorkSession
    |> where([w], w.user_id == ^user_id and w.started_at >= ^today_start)
    |> order_by([w], desc: w.started_at)
    |> Repo.all()
  end
end
