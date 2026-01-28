defmodule HourlyTracker.Repo do
  use Ecto.Repo,
    otp_app: :hourly_tracker,
    adapter: Ecto.Adapters.Postgres
end
