defmodule WordQuizWeb.QuizLiveTest do
  use WordQuizWeb.ConnCase

  import Phoenix.LiveViewTest

  defp answer_first_option(view) do
    view |> element("button[phx-click=answer]:first-of-type") |> render_click()
  end

  test "Next pushes a new URL per question and back restores the earlier one", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    answer_first_option(view)
    view |> element("button", "Next") |> render_click()
    assert_patch(view, ~p"/?q=1")

    # Browser back button
    html = render_patch(view, ~p"/")
    assert html =~ "Reviewing question 1 of 2"
    assert html =~ "1 answered"

    # Revisited question is already answered and read-only
    refute has_element?(view, "button[phx-click=answer]:not([disabled])")

    # Next from a past question moves forward through history
    view |> element("button", "Next") |> render_click()
    assert_patch(view, ~p"/?q=1")
    refute render(view) =~ "Reviewing"
  end

  test "an unknown question index redirects to the latest question", %{conn: conn} do
    assert {:error, {:live_redirect, %{to: "/"}}} = live(conn, ~p"/?q=7")
  end
end
