defmodule WordQuizWeb.AboutLiveTest do
  use WordQuizWeb.ConnCase

  import Phoenix.LiveViewTest

  test "GET /about tells who made the site, what Lepton is, and how it's hosted", %{conn: conn} do
    html = conn |> get(~p"/about") |> html_response(200)

    assert html =~ "Daniel Jaouen"
    assert html =~ "mailto:daniel@danieljaouen.com"
    assert html =~ "https://trylepton.app/"
    assert html =~ "How this site is hosted"
    assert html =~ "Cloudflare Tunnel"
  end

  test "the quiz links to About, and About links back", %{conn: conn} do
    {:ok, quiz, _html} = live(conn, ~p"/")

    {:ok, about, _html} =
      quiz
      |> element("footer a", "About Word Quiz")
      |> render_click()
      |> follow_redirect(conn, ~p"/about")

    assert {:ok, _quiz, _html} =
             about
             |> element("a", "Back to the quiz")
             |> render_click()
             |> follow_redirect(conn, ~p"/")
  end
end
