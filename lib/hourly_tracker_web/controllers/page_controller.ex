defmodule HourlyTrackerWeb.PageController do
  use HourlyTrackerWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
