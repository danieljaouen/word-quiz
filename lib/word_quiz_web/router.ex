defmodule WordQuizWeb.Router do
  use WordQuizWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {WordQuizWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", WordQuizWeb do
    pipe_through :browser

    live_session :default, session: {WordQuizWeb.ClientIp, :session, []} do
      live "/", QuizLive
      live "/about", AboutLive
    end
  end

  # Other scopes may use custom stacks.
  # scope "/api", WordQuizWeb do
  #   pipe_through :api
  # end
end
