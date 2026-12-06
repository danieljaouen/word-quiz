defmodule WordQuizWeb.Plugs.RemoteIpLogger do
  @moduledoc """
  Adds the client's IP address to the Logger metadata as `:remote_ip`.

  Must run after `WordQuizWeb.Plugs.TrustedProxy` (with `{:remote_ip, "cf-connecting-ip"}`)
  so that `conn.remote_ip` holds the original client IP from Cloudflare's
  `CF-Connecting-IP` header rather than the proxy's address.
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
