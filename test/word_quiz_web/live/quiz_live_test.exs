defmodule WordQuizWeb.QuizLiveTest do
  use WordQuizWeb.ConnCase

  import Phoenix.LiveViewTest

  defp answer_first_option(view) do
    view |> element("button[phx-click=answer]:first-of-type") |> render_click()
  end

  test "GET / renders the quiz on the initial (non-websocket) request", %{conn: conn} do
    conn = get(conn, ~p"/")
    document = conn |> html_response(200) |> LazyHTML.from_document()

    assert document |> LazyHTML.query("[data-phx-main]") |> Enum.count() == 1
    assert document |> LazyHTML.query("button[phx-click=answer]") |> Enum.count() > 0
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

  describe "answer rate limiting" do
    # A unique IP per test keeps counters from leaking between tests
    setup %{conn: conn} do
      n = System.unique_integer([:positive])
      ip = {203, 0, rem(div(n, 256), 256), rem(n, 256)}
      %{conn: %{conn | remote_ip: ip}, ip: ip |> :inet.ntoa() |> to_string()}
    end

    test "answers within the limit are recorded", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/")

      answer_first_option(view)

      assert render(view) =~ "1 answered"
      refute has_element?(view, "#rate-limit-notice")
    end

    test "answers over 60 per minute from one IP are rejected", %{conn: conn, ip: ip} do
      for _ <- 1..WordQuiz.RateLimit.answer_limit(), do: :ok = WordQuiz.RateLimit.check_answer(ip)

      {:ok, view, _html} = live(conn, ~p"/")
      answer_first_option(view)

      assert has_element?(view, "#rate-limit-notice")
      assert render(view) =~ "0 answered"
      # The question stays answerable once the window resets
      assert has_element?(view, "button[phx-click=answer]:not([disabled])")
    end

    test "the limit is per IP", %{conn: conn} do
      for _ <- 1..WordQuiz.RateLimit.answer_limit(),
          do: :ok = WordQuiz.RateLimit.check_answer("198.51.100.1")

      {:ok, view, _html} = live(conn, ~p"/")
      answer_first_option(view)

      refute has_element?(view, "#rate-limit-notice")
      assert render(view) =~ "1 answered"
    end
  end
end
