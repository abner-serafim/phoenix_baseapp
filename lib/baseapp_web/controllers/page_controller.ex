defmodule BaseappWeb.PageController do
  use BaseappWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
