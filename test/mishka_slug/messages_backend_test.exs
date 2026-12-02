# SPDX-FileCopyrightText: 2026 Mishka Group contributors <https://github.com/mishka-group/mishka_slug/graphs/contributors>
#
# SPDX-License-Identifier: Apache-2.0

defmodule MishkaSlug.MessagesBackendTest do
  @moduledoc """
  The backend MishkaSlug translates through: its own `:gettext_backend`, else `MishkaCmsCore.Gettext`
  once Mishka CMS names the site's catalog, else `MishkaSlug.Gettext`. The tests change the
  application env, so they run one at a time.
  """
  use ExUnit.Case, async: false

  alias MishkaSlug.Messages

  setup do
    own = Application.fetch_env(:mishka_slug, :gettext_backend)
    site = Application.fetch_env(:mishka_cms_core, :gettext_backend)

    on_exit(fn ->
      restore(:mishka_slug, own)
      restore(:mishka_cms_core, site)
    end)
  end

  defp restore(app, {:ok, value}), do: Application.put_env(app, :gettext_backend, value)
  defp restore(app, :error), do: Application.delete_env(app, :gettext_backend)

  test "its own backend wins over Mishka CMS's" do
    Application.put_env(:mishka_slug, :gettext_backend, MyApp.Gettext)
    Application.put_env(:mishka_cms_core, :gettext_backend, MySite.Gettext)

    assert Messages.gettext_backend() == MyApp.Gettext
  end

  test "with none of its own, it follows the catalog Mishka CMS names" do
    Application.delete_env(:mishka_slug, :gettext_backend)
    Application.put_env(:mishka_cms_core, :gettext_backend, MySite.Gettext)

    assert Messages.gettext_backend() == MishkaCmsCore.Gettext
  end

  test "outside Mishka CMS, with none of its own, it reads its own catalog" do
    Application.delete_env(:mishka_slug, :gettext_backend)
    Application.delete_env(:mishka_cms_core, :gettext_backend)

    assert Messages.gettext_backend() == MishkaSlug.Gettext
  end
end
