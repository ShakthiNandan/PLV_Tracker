defmodule HourlyTrackerWeb.DashboardLive do
  use HourlyTrackerWeb, :live_view
  alias HourlyTracker.Work

  def mount(_params, _session, socket) do
    if connected?(socket) do
      Process.send_after(self(), :tick, 1000)
    end

    user = socket.assigns.current_scope.user

    # Reload data ensures we have fresh state
    socket =
      socket
      |> assign(:current_user, user)
      |> assign(:page_title, "Chronolog Dashboard")
      |> assign(:active_session, Work.get_active_session(user.id))
      |> stream(:todays_sessions, Work.list_todays_sessions(user.id))
      |> assign(:intent, "")
      |> assign(:now, DateTime.utc_now())

    {:ok, socket}
  end

  def handle_info(:tick, socket) do
    Process.send_after(self(), :tick, 1000)
    {:noreply, assign(socket, :now, DateTime.utc_now())}
  end

  def handle_event("update_intent", %{"value" => value}, socket) do
    {:noreply, assign(socket, :intent, value)}
  end

  def handle_event("clock_in", %{"intent" => intent}, socket) do
    user = socket.assigns.current_scope.user

    case Work.start_session(user.id, intent) do
      {:ok, session} ->
        {:noreply,
         socket
         |> assign(:active_session, session)
         |> assign(:intent, "")
         |> stream_insert(:todays_sessions, session, at: 0)}

      {:error, _reason} ->
        {:noreply, put_flash(socket, :error, "Could not clock in.")}
    end
  end

  def handle_event("clock_out", _, socket) do
    user = socket.assigns.current_scope.user

    case Work.stop_session(user.id) do
      {:ok, session} ->
        # We need to update the session in the stream.
        # Since stream items are identified by ID, inserting it again updates it.
        {:noreply,
         socket
         |> assign(:active_session, nil)
         |> stream_insert(:todays_sessions, session)}

      {:error, _reason} ->
        {:noreply, put_flash(socket, :error, "Could not clock out.")}
    end
  end

  defp time_of_day(datetime) do
    hour = datetime.hour

    cond do
      hour < 12 -> "morning"
      hour < 18 -> "afternoon"
      true -> "evening"
    end
  end

  defp format_duration(diff_seconds) do
    hours = div(diff_seconds, 3600)
    rem = rem(diff_seconds, 3600)
    minutes = div(rem, 60)
    seconds = rem(rem, 60)

    cond do
      hours > 0 -> "#{hours}:#{pad(minutes)}:#{pad(seconds)}"
      true -> "#{pad(minutes)}:#{pad(seconds)}"
    end
  end

  defp format_duration_sec(nil), do: "-"
  defp format_duration_sec(seconds), do: format_duration(seconds)

  defp pad(i), do: String.pad_leading("#{i}", 2, "0")
end
