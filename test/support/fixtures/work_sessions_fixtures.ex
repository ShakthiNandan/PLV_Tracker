defmodule HourlyTracker.WorkFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `HourlyTracker.Work` context.
  """

  @doc """
  Generate a work_session.
  """
  def work_session_fixture(attrs \\ %{}) do
    user = HourlyTracker.AccountsFixtures.user_fixture()
    
    {:ok, work_session} =
      attrs
      |> Enum.into(%{
        user_id: user.id,
        duration_seconds: 42,
        ended_at: ~U[2026-01-28 05:32:00Z],
        intent_note: "some intent note",
        started_at: ~U[2026-01-28 05:32:00Z],
        status: "active"
      })
      |> HourlyTracker.Work.create_work_session()

    work_session
  end
end
