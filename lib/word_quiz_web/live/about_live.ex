defmodule WordQuizWeb.AboutLive do
  @moduledoc """
  The About page: who made Word Quiz, what Lepton is, and how the site is
  self-hosted on it.
  """
  use WordQuizWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "About · Word Quiz")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="min-h-screen bg-base-100">
      <header class="w-full bg-gradient-to-r from-violet-700 via-purple-700 to-indigo-700 shadow-lg">
        <div class="mx-auto max-w-3xl px-4 py-5 flex items-center justify-between">
          <div>
            <h1 class="text-2xl font-bold text-white tracking-tight">About</h1>
            <p class="text-purple-200 text-sm">Word Quiz, its maker, and the machine it runs on</p>
          </div>
          <.link navigate={~p"/"} class="btn btn-sm bg-white/15 border-0 text-white hover:bg-white/25">
            <span aria-hidden="true">&larr;</span> Back to the quiz
          </.link>
        </div>
      </header>

      <main class="mx-auto max-w-3xl px-4 py-8 space-y-6">
        <section class="card bg-base-200 shadow-xl">
          <div class="card-body">
            <h2 class="card-title text-purple-500">Word Quiz</h2>
            <p>
              Word Quiz is a vocabulary quiz for building advanced word knowledge, the kind
              the SAT, GRE, GMAT and other standardized tests ask for. Each question gives
              a word and asks for its definition, or a definition and asks for its word.
            </p>
            <p>
              It's written in <a href="https://elixir-lang.org/" class="link link-primary">Elixir</a>
              with
              <a href="https://www.phoenixframework.org/" class="link link-primary">Phoenix LiveView</a>
              and Tailwind CSS, built with the help of <a
                href="https://claude.com/claude-code"
                class="link link-primary"
              >Claude</a>.
            </p>
          </div>
        </section>

        <section class="card bg-base-200 shadow-xl">
          <div class="card-body">
            <h2 class="card-title text-purple-500">Who made it</h2>
            <p>
              Word Quiz is made by Daniel Jaouen, who also created Lepton, the operating
              system this site runs on. The vocabulary was curated by Daniel.
            </p>
            <p>
              More about Daniel and Daniel's other projects at <a
                href="https://danieljaouen.com/"
                class="link link-primary"
              >danieljaouen.com</a>.
            </p>
            <p>
              Find Daniel's work on <a
                href="https://github.com/danieljaouen"
                class="link link-primary"
              >GitHub</a>,
              including the source of
              <a href="https://github.com/danieljaouen/word-quiz" class="link link-primary">Word Quiz</a>
              and <a href="https://github.com/danieljaouen/lepton" class="link link-primary">Lepton</a>.
            </p>
            <p>
              Questions or feedback? Email <a
                href="mailto:daniel@danieljaouen.com"
                class="link link-primary"
              >daniel@danieljaouen.com</a>.
            </p>
          </div>
        </section>

        <section class="card bg-base-200 shadow-xl">
          <div class="card-body">
            <h2 class="card-title text-purple-500">Lepton</h2>
            <p>
              <a href="https://trylepton.app/" class="link link-primary">Lepton</a>
              is a Unix-like operating system for 64-bit ARM computers whose entire userland
              is written in Elixir. Init, networking, terminals, the shell, the core
              utilities, the editor, git, the service manager and the web server all run on
              the BEAM, Erlang's virtual machine, which is the system's first process
              (PID 1). Beneath it sit only the Linux kernel and the Erlang runtime.
            </p>
            <p>
              It boots in a virtual machine (UTM or QEMU) or on a Mac with Apple silicon,
              and it is configured by your own dotfiles.
            </p>
          </div>
        </section>

        <section class="card bg-base-200 shadow-xl">
          <div class="card-body">
            <h2 class="card-title text-purple-500">How this site is hosted</h2>
            <p>
              There's no cloud platform here: Word Quiz is self-hosted on a machine running Lepton.
            </p>
            <ul class="list-disc pl-6 space-y-2">
              <li>
                <strong>The app</strong>
                is a Phoenix server that runs as a Lepton service, under an unprivileged
                account. Lepton's service manager (<code>svc</code>) starts it once the network is
                up and restarts it if it stops.
              </li>
              <li>
                <strong>The web server</strong>
                in front of it is Lepton's own <code>httpd</code>, also written in Elixir. It
                passes requests and LiveView's WebSockets on to the app, and it limits
                request sizes and how many requests each visitor can make.
              </li>
              <li>
                <strong>The way in</strong>
                is a <a href="https://www.cloudflare.com/products/tunnel/" class="link link-primary">Cloudflare Tunnel</a>.
                Its connector, <code>cloudflared</code>, runs in a Docker container on Lepton
                and connects out to Cloudflare. Cloudflare serves the site over HTTPS and
                passes visits through that connection, so the machine doesn't need to
                expose the app to the internet directly.
              </li>
            </ul>
            <p>
              So everything from the system's first process to the page you're reading,
              apart from Linux and the tunnel's connector, is Elixir.
            </p>
            <p>
              Lepton's guides explain each piece:
              <a href="https://trylepton.app/docs/web.html" class="link link-primary">web servers</a>
              and <a href="https://trylepton.app/docs/services.html" class="link link-primary">services</a>.
            </p>
          </div>
        </section>
      </main>
    </div>
    """
  end
end
