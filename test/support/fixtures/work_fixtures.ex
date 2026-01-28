defmodule HourlyTracker.WorkFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `HourlyTracker.Work` context.
  """

  @doc """
  Generate a work_session.
  """
  def work_session_fixture(attrs \\ %{}) do
    {:ok, work_session} =
      attrs
      |> Enum.into(%{
        duration_seconds: 42,
        ended_at: ~U[2026-01-27 06:17:00Z],
        intent_note: "some intent_note",
        started_at: ~U[2026-01-27 06:17:00Z],
        status: "some status"
      })
      |> HourlyTracker.Work.create_work_session()

    work_session
  end
end
