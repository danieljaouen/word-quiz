defmodule WordQuiz.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      WordQuizWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:word_quiz, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: WordQuiz.PubSub},
      {WordQuiz.RateLimit, clean_period: :timer.minutes(1)},
      # Start a worker by calling: WordQuiz.Worker.start_link(arg)
      # {WordQuiz.Worker, arg},
      # Start to serve requests, typically the last entry
      WordQuizWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: WordQuiz.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    WordQuizWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
