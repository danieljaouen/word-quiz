defmodule WordQuizWeb.QuizLive do
  use WordQuizWeb, :live_view

  alias WordQuiz.Words

  # Every question shown is kept in `history` (index => %{question, selected}) and
  # addressed by the `?q=` URL param, so the browser's back/forward buttons step
  # through past questions. Revisited questions are read-only: the score counts
  # each question once, when it is first answered.
  def mount(_params, session, socket) do
    {:ok,
     assign(socket,
       client_ip: Map.get(session, "client_ip", "unknown"),
       rate_limited: false,
       history: %{0 => %{question: Words.random_question(), selected: nil}},
       index: 0,
       correct_count: 0,
       total_count: 0,
       page_title: "Word Quiz"
     )}
  end

  def handle_params(params, _uri, socket) do
    last = map_size(socket.assigns.history) - 1

    case Integer.parse(Map.get(params, "q", "0")) do
      {index, ""} when index in 0..last//1 ->
        {:noreply, show_question(socket, index)}

      _ ->
        # Unknown index (e.g. after a reload, which starts a fresh quiz)
        {:noreply, push_patch(socket, to: question_path(last), replace: true)}
    end
  end

  def handle_event("answer", %{"option" => option_text}, socket) do
    cond do
      socket.assigns.answered ->
        {:noreply, socket}

      WordQuiz.RateLimit.check_answer(socket.assigns.client_ip) != :ok ->
        {:noreply, assign(socket, rate_limited: true)}

      true ->
        {:noreply, record_answer(socket, option_text)}
    end
  end

  def handle_event("next", _params, socket) do
    next = socket.assigns.index + 1

    socket =
      if Map.has_key?(socket.assigns.history, next) do
        socket
      else
        update(
          socket,
          :history,
          &Map.put(&1, next, %{question: Words.random_question(), selected: nil})
        )
      end

    {:noreply, push_patch(socket, to: question_path(next))}
  end

  defp record_answer(socket, option_text) do
    option = Enum.find(socket.assigns.question.options, &(&1.text == option_text))
    is_correct = option != nil && option.is_correct
    index = socket.assigns.index

    socket
    |> update(:history, &put_in(&1, [index, :selected], option_text))
    |> assign(
      rate_limited: false,
      correct_count: socket.assigns.correct_count + if(is_correct, do: 1, else: 0),
      total_count: socket.assigns.total_count + 1
    )
    |> show_question(index)
  end

  defp show_question(socket, index) do
    %{question: question, selected: selected} = Map.fetch!(socket.assigns.history, index)

    assign(socket,
      index: index,
      question: question,
      selected: selected,
      answered: selected != nil,
      reviewing: index < map_size(socket.assigns.history) - 1
    )
  end

  defp question_path(0), do: ~p"/"
  defp question_path(index), do: ~p"/?#{[q: index]}"

  defp option_class(option, selected, answered) do
    base =
      "btn btn-lg w-full text-left h-auto min-h-16 py-3 px-4 whitespace-normal text-wrap justify-start font-normal leading-snug"

    cond do
      not answered ->
        base <> " btn-outline"

      option.is_correct ->
        base <> " btn-success"

      option.text == selected ->
        base <> " btn-error"

      true ->
        base <> " btn-outline opacity-50"
    end
  end

  defp score_color(_correct, total) when total == 0, do: "text-base-content"

  defp score_color(correct, total) do
    pct = correct / total

    cond do
      pct >= 0.8 -> "text-success"
      pct >= 0.6 -> "text-warning"
      true -> "text-error"
    end
  end

  def render(assigns) do
    ~H"""
    <div class="min-h-screen bg-base-100">
      <%!-- Banner --%>
      <header class="w-full bg-gradient-to-r from-violet-700 via-purple-700 to-indigo-700 shadow-lg">
        <div class="mx-auto max-w-3xl px-4 py-5 flex items-center justify-between">
          <div class="flex items-center gap-3">
            <svg
              xmlns="http://www.w3.org/2000/svg"
              viewBox="0 0 48 48"
              class="w-10 h-10 shrink-0"
              aria-hidden="true"
            >
              <rect width="48" height="48" rx="8" fill="rgba(255,255,255,0.15)" />
              <path
                d="M8 12 Q8 10 10 10 L22 10 Q24 10 24 12 L24 36 Q24 38 22 38 L10 38 Q8 38 8 36 Z"
                fill="white"
                opacity="0.9"
              />
              <path
                d="M40 12 Q40 10 38 10 L26 10 Q24 10 24 12 L24 36 Q24 38 26 38 L38 38 Q40 38 40 36 Z"
                fill="white"
                opacity="0.7"
              />
              <line
                x1="12"
                y1="16"
                x2="20"
                y2="16"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="12"
                y1="20"
                x2="20"
                y2="20"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="12"
                y1="24"
                x2="20"
                y2="24"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="12"
                y1="28"
                x2="20"
                y2="28"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="28"
                y1="16"
                x2="36"
                y2="16"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="28"
                y1="20"
                x2="36"
                y2="20"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="28"
                y1="24"
                x2="36"
                y2="24"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
              <line
                x1="28"
                y1="28"
                x2="36"
                y2="28"
                stroke="#7c3aed"
                stroke-width="1.5"
                stroke-linecap="round"
              />
            </svg>
            <div>
              <h1 class="text-2xl font-bold text-white tracking-tight">Word Quiz</h1>
              <p class="text-purple-200 text-xs">Vocabulary prep for SAT, GRE, GMAT &amp; more</p>
            </div>
          </div>
          <div class="text-right">
            <div
              class={"text-3xl font-bold #{score_color(@correct_count, @total_count)}"}
              style="color: white;"
            >
              <span class="text-white">{@correct_count}</span><span class="text-purple-300 text-xl"> / {@total_count}</span>
            </div>
            <div class="text-purple-200 text-xs">correct</div>
          </div>
        </div>
      </header>

      <%!-- Quiz area --%>
      <main class="mx-auto max-w-3xl px-4 py-8">
        <%!-- Score progress bar --%>
        <div class="mb-6">
          <div class="flex justify-between text-sm text-base-content/60 mb-1">
            <span>{@total_count} answered</span>
            <span>
              <%= if @total_count > 0 do %>
                {Float.round(@correct_count / @total_count * 100, 1)}% correct
              <% else %>
                —
              <% end %>
            </span>
          </div>
          <div class="w-full h-2 bg-base-300 rounded-full overflow-hidden">
            <div
              class="h-full bg-gradient-to-r from-violet-500 to-purple-600 rounded-full transition-all duration-500"
              style={"width: #{if @total_count > 0, do: Float.round(@correct_count / @total_count * 100, 1), else: 0}%"}
            />
          </div>
        </div>

        <%= if @reviewing do %>
          <div class="text-xs text-base-content/60 mb-2">
            Reviewing question {@index + 1} of {map_size(@history)}
          </div>
        <% end %>

        <%!-- Question card --%>
        <div class="card bg-base-200 shadow-xl mb-6">
          <div class="card-body py-8 px-6">
            <div class="text-xs font-semibold uppercase tracking-widest text-purple-500 mb-3">
              <%= if @question.mode == :word_to_def do %>
                Which definition matches this word?
              <% else %>
                Which word matches this definition?
              <% end %>
            </div>

            <%= if @question.mode == :word_to_def do %>
              <h2 class="text-4xl font-bold text-base-content tracking-tight">
                {@question.correct.word}
              </h2>
            <% else %>
              <p class="text-xl text-base-content leading-relaxed">
                {@question.correct.definition}
              </p>
            <% end %>
          </div>
        </div>

        <%= if @rate_limited do %>
          <div id="rate-limit-notice" role="alert" class="alert alert-warning mb-4">
            You're answering too quickly. Please wait a moment and try again.
          </div>
        <% end %>

        <%!-- Options --%>
        <div class="grid grid-cols-1 gap-3 mb-6">
          <%= for option <- @question.options do %>
            <button
              class={option_class(option, @selected, @answered)}
              phx-click="answer"
              phx-value-option={option.text}
              disabled={@answered}
            >
              <%= if @answered && option.is_correct do %>
                <span class="mr-2 font-bold">✓</span>
              <% end %>
              <%= if @answered && option.text == @selected && !option.is_correct do %>
                <span class="mr-2 font-bold">✗</span>
              <% end %>
              {option.text}
            </button>
          <% end %>
        </div>

        <%!-- Feedback & Next --%>
        <%= if @answered do %>
          <div class="flex items-center justify-between gap-4 mt-2">
            <div class={"text-sm font-semibold #{if Enum.find(@question.options, &(&1.text == @selected && &1.is_correct)), do: "text-success", else: "text-error"}"}>
              <%= if Enum.find(@question.options, &(&1.text == @selected && &1.is_correct)) do %>
                Correct!
              <% else %>
                The correct answer was:
                <span class="italic">{Enum.find(@question.options, & &1.is_correct).text}</span>
              <% end %>
            </div>
            <button class="btn btn-primary" phx-click="next">
              Next <span aria-hidden="true">&rarr;</span>
            </button>
          </div>
        <% end %>
      </main>

      <footer class="mx-auto max-w-3xl px-4 pb-8 text-center text-sm text-base-content/60">
        <.link navigate={~p"/about"} class="link link-hover">About Word Quiz</.link>
      </footer>
    </div>
    """
  end
end
