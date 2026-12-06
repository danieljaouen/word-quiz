defmodule WordQuizWeb.PageControllerTest do
  use WordQuizWeb.ConnCase

  test "GET / renders the quiz on the initial (non-websocket) request", %{conn: conn} do
    conn = get(conn, ~p"/")
    document = conn |> html_response(200) |> LazyHTML.from_document()

    assert document |> LazyHTML.query("[data-phx-main]") |> Enum.count() == 1
    assert document |> LazyHTML.query("button[phx-click=answer]") |> Enum.count() > 0
  end
end
