defmodule WordQuizWeb.PageController do
  use WordQuizWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
