defmodule HourlyTracker.WorkSessionsTest do
  use HourlyTracker.DataCase

  alias HourlyTracker.WorkSessions

  describe "work_sessions" do
    alias HourlyTracker.WorkSessions.WorkSession

    import HourlyTracker.WorkSessionsFixtures

    @invalid_attrs %{status: nil, started_at: nil, "\\": nil, ended_at: nil, duration_seconds: nil, note: nil}

    test "list_work_sessions/0 returns all work_sessions" do
      work_session = work_session_fixture()
      assert WorkSessions.list_work_sessions() == [work_session]
    end

    test "get_work_session!/1 returns the work_session with given id" do
      work_session = work_session_fixture()
      assert WorkSessions.get_work_session!(work_session.id) == work_session
    end

    test "create_work_session/1 with valid data creates a work_session" do
      valid_attrs = %{status: "some status", started_at: ~U[2026-01-27 05:32:00Z], "\\": "some \\", ended_at: ~U[2026-01-27 05:32:00Z], duration_seconds: 42, note: "some note"}

      assert {:ok, %WorkSession{} = work_session} = WorkSessions.create_work_session(valid_attrs)
      assert work_session.status == "some status"
      assert work_session.started_at == ~U[2026-01-27 05:32:00Z]
      assert work_session.\ == "some \\"
      assert work_session.ended_at == ~U[2026-01-27 05:32:00Z]
      assert work_session.duration_seconds == 42
      assert work_session.note == "some note"
    end

    test "create_work_session/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = WorkSessions.create_work_session(@invalid_attrs)
    end

    test "update_work_session/2 with valid data updates the work_session" do
      work_session = work_session_fixture()
      update_attrs = %{status: "some updated status", started_at: ~U[2026-01-28 05:32:00Z], "\\": "some updated \\", ended_at: ~U[2026-01-28 05:32:00Z], duration_seconds: 43, note: "some updated note"}

      assert {:ok, %WorkSession{} = work_session} = WorkSessions.update_work_session(work_session, update_attrs)
      assert work_session.status == "some updated status"
      assert work_session.started_at == ~U[2026-01-28 05:32:00Z]
      assert work_session.\ == "some updated \\"
      assert work_session.ended_at == ~U[2026-01-28 05:32:00Z]
      assert work_session.duration_seconds == 43
      assert work_session.note == "some updated note"
    end

    test "update_work_session/2 with invalid data returns error changeset" do
      work_session = work_session_fixture()
      assert {:error, %Ecto.Changeset{}} = WorkSessions.update_work_session(work_session, @invalid_attrs)
      assert work_session == WorkSessions.get_work_session!(work_session.id)
    end

    test "delete_work_session/1 deletes the work_session" do
      work_session = work_session_fixture()
      assert {:ok, %WorkSession{}} = WorkSessions.delete_work_session(work_session)
      assert_raise Ecto.NoResultsError, fn -> WorkSessions.get_work_session!(work_session.id) end
    end

    test "change_work_session/1 returns a work_session changeset" do
      work_session = work_session_fixture()
      assert %Ecto.Changeset{} = WorkSessions.change_work_session(work_session)
    end
  end
end
