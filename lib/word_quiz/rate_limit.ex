defmodule WordQuiz.RateLimit do
  @moduledoc """
  In-memory (ETS) rate limiter backed by Hammer.

  Counters live only on this node and reset on restart, which is fine for a
  single-node deployment. Switch the backend (e.g. to Redis) if the app is
  ever clustered and limits must be shared across nodes.
  """
  use Hammer, backend: :ets

  @answer_limit 60
  @answer_scale :timer.minutes(1)

  @doc """
  Records an answer submission from `client_ip` and returns `:ok` if it is
  within #{@answer_limit} per minute, or `{:error, retry_after_ms}` otherwise.
  """
  def check_answer(client_ip) do
    case hit("answer:#{client_ip}", @answer_scale, @answer_limit) do
      {:allow, _count} -> :ok
      {:deny, retry_after} -> {:error, retry_after}
    end
  end

  def answer_limit, do: @answer_limit
end
