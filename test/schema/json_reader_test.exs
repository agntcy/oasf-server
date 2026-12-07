# Copyright AGNTCY Contributors (https://github.com/agntcy)
# SPDX-License-Identifier: Apache-2.0

defmodule Schema.JsonReaderTest do
  # Changes the working directory, which is global to the VM.
  use ExUnit.Case, async: false

  alias Schema.JsonReader

  describe "read_extensions/2" do
    @describetag :tmp_dir

    setup %{tmp_dir: tmp_dir} do
      home = Path.join(tmp_dir, "schema")
      cwd = Path.join(tmp_dir, "server")

      write_extension(Path.join([home, "extensions", "example"]), "example")
      write_extension(Path.join([cwd, "extensions", "shadow"]), "shadow")

      previous = File.cwd!()
      File.cd!(cwd)
      on_exit(fn -> File.cd!(previous) end)

      %{home: home, cwd: cwd}
    end

    test "resolves a relative path against the schema directory, not the working directory",
         %{home: home} do
      assert names(JsonReader.read_extensions(home, "extensions")) == ["example"]
    end

    test "resolves each path of a list against the schema directory", %{home: home} do
      assert names(JsonReader.read_extensions(home, ["extensions"])) == ["example"]
    end

    test "uses an absolute path as it is", %{home: home, cwd: cwd} do
      path = Path.join(cwd, "extensions")
      assert names(JsonReader.read_extensions(home, path)) == ["shadow"]
    end
  end

  defp write_extension(dir, name) do
    File.mkdir_p!(dir)

    File.write!(
      Path.join(dir, "extension.json"),
      ~s({"caption": "#{name}", "name": "#{name}", "uid": 997, "version": "0.1.0"})
    )
  end

  defp names(extensions), do: Enum.map(extensions, & &1[:name])
end
