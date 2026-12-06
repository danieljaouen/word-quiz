defmodule WordQuizWeb.ClientIp do
  @moduledoc """
  Hands the client's IP address to LiveViews.

  LiveView events arrive over the websocket and never pass through the
  endpoint's plugs, so the socket can't see the `CF-Connecting-IP` rewrite.
  Instead, `session/1` runs during the initial HTTP request (after
  `Plug.RewriteOn` has set `conn.remote_ip`) and its result is embedded in
  the signed LiveView session, so clients cannot forge it.
  """

  @doc "Used as the `:session` MFA of a `live_session`."
  def session(conn) do
    %{"client_ip" => conn.remote_ip |> :inet.ntoa() |> to_string()}
  end
end
