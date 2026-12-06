defmodule WordQuizWeb.Plugs.RemoteIpLogger do
  @moduledoc """
  Adds the client's IP address to the Logger metadata as `:remote_ip`.

  Must run after `Plug.RewriteOn` (with `:x_forwarded_for`) so that
  `conn.remote_ip` holds the original client IP from the
  `X-Forwarded-For` header rather than the proxy's address.
  """
  @behaviour Plug

  @impl true
  def init(opts), do: opts

  @impl true
  def call(conn, _opts) do
    Logger.metadata(remote_ip: conn.remote_ip |> :inet.ntoa() |> to_string())
    conn
  end
end
