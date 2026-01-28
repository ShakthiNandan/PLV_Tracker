defmodule HourlyTracker.WorkTest do
  use HourlyTracker.DataCase

  alias HourlyTracker.Work

  describe "work_sessions" do
    alias HourlyTracker.Work.WorkSession

    import HourlyTracker.WorkFixtures

    @invalid_attrs %{
      status: nil,
      started_at: nil,
      ended_at: nil,
      duration_seconds: nil,
      intent_note: nil
    }

    test "list_work_sessions/0 returns all work_sessions" do
      work_session = work_session_fixture()
      assert Work.list_work_sessions() == [work_session]
    end

    test "get_work_session!/1 returns the work_session with given id" do
      work_session = work_session_fixture()
      assert Work.get_work_session!(work_session.id) == work_session
    end

    test "create_work_session/1 with valid data creates a work_session" do
      valid_attrs = %{
        status: "some status",
        started_at: ~U[2026-01-27 06:17:00Z],
        ended_at: ~U[2026-01-27 06:17:00Z],
        duration_seconds: 42,
        intent_note: "some intent_note"
      }

      assert {:ok, %WorkSession{} = work_session} = Work.create_work_session(valid_attrs)
      assert work_session.status == "some status"
      assert work_session.started_at == ~U[2026-01-27 06:17:00Z]
      assert work_session.ended_at == ~U[2026-01-27 06:17:00Z]
      assert work_session.duration_seconds == 42
      assert work_session.intent_note == "some intent_note"
    end

    test "create_work_session/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Work.create_work_session(@invalid_attrs)
    end

    test "update_work_session/2 with valid data updates the work_session" do
      work_session = work_session_fixture()

      update_attrs = %{
        status: "some updated status",
        started_at: ~U[2026-01-28 06:17:00Z],
        ended_at: ~U[2026-01-28 06:17:00Z],
        duration_seconds: 43,
        intent_note: "some updated intent_note"
      }

      assert {:ok, %WorkSession{} = work_session} =
               Work.update_work_session(work_session, update_attrs)

      assert work_session.status == "some updated status"
      assert work_session.started_at == ~U[2026-01-28 06:17:00Z]
      assert work_session.ended_at == ~U[2026-01-28 06:17:00Z]
      assert work_session.duration_seconds == 43
      assert work_session.intent_note == "some updated intent_note"
    end

    test "update_work_session/2 with invalid data returns error changeset" do
      work_session = work_session_fixture()
      assert {:error, %Ecto.Changeset{}} = Work.update_work_session(work_session, @invalid_attrs)
      assert work_session == Work.get_work_session!(work_session.id)
    end

    test "delete_work_session/1 deletes the work_session" do
      work_session = work_session_fixture()
      assert {:ok, %WorkSession{}} = Work.delete_work_session(work_session)
      assert_raise Ecto.NoResultsError, fn -> Work.get_work_session!(work_session.id) end
    end

    test "change_work_session/1 returns a work_session changeset" do
      work_session = work_session_fixture()
      assert %Ecto.Changeset{} = Work.change_work_session(work_session)
    end
  end
end
