# SPDX-FileCopyrightText: 2019 ash contributors <https://github.com/ash-project/ash/graphs/contributors>
#
# SPDX-License-Identifier: MIT

# The loaded protocol may be Ash's own previous build during recompilation.
# Only defer to a separately installed :comparable application.
if :code.lib_dir(:comparable) == {:error, :bad_name} or not Code.ensure_loaded?(Comparable) do
  defprotocol Comparable do
    @moduledoc """
    Protocol which describes ordering relation for pair of types
    """

    @type t :: Comparable.t()
    @type ord :: :gt | :lt | :eq

    @doc """
    Accepts struct with fields :left and :right and returns ord value
    """
    @spec compare(t) :: ord
    def compare(left_and_right)
  end
end
