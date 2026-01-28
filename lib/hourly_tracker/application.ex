defmodule HourlyTracker.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      HourlyTrackerWeb.Telemetry,
      HourlyTracker.Repo,
      {DNSCluster, query: Application.get_env(:hourly_tracker, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: HourlyTracker.PubSub},
      # Start a worker by calling: HourlyTracker.Worker.start_link(arg)
      # {HourlyTracker.Worker, arg},
      # Start to serve requests, typically the last entry
      HourlyTrackerWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HourlyTracker.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    HourlyTrackerWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
