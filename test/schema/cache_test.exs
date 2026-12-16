# Copyright AGNTCY Contributors (https://github.com/agntcy)
# SPDX-License-Identifier: Apache-2.0

defmodule Schema.CacheTest do
  use ExUnit.Case, async: true

  alias Schema.Cache

  describe "update_class_uid/2 for an extension class" do
    setup do
      category = %{
        name: "example_verticals",
        caption: "Example Verticals",
        uid: 1,
        extends: "base_domain",
        category: true,
        extension: "example",
        extension_id: 998
      }

      leaf = %{
        name: "cold_chain_logistics",
        caption: "Cold Chain Logistics",
        uid: 1,
        extension: "example",
        extension_id: 998
      }

      classes = %{
        base_domain: %{name: "base_domain", caption: "Base Domain"},
        "example/example_verticals": category
      }

      %{leaf: leaf, classes: classes}
    end

    test "finds a sibling category named by its bare name", %{leaf: leaf, classes: classes} do
      class = Cache.update_class_uid(Map.put(leaf, :extends, "example_verticals"), classes)

      assert class[:category] == "example_verticals"
      assert class[:category_name] == "Example Verticals"
      assert class[:uid] == 9_980_101
    end

    test "finds a sibling category named by its scoped name", %{leaf: leaf, classes: classes} do
      class =
        Cache.update_class_uid(Map.put(leaf, :extends, "example/example_verticals"), classes)

      assert class[:category] == "example_verticals"
      assert class[:uid] == 9_980_101
    end

    test "finds a sibling category through an intermediate class", %{leaf: leaf, classes: classes} do
      middle = %{
        name: "logistics",
        uid: 2,
        extends: "example_verticals",
        extension: "example",
        extension_id: 998
      }

      classes = Map.put(classes, :"example/logistics", middle)
      class = Cache.update_class_uid(Map.put(leaf, :extends, "logistics"), classes)

      assert class[:category] == "example_verticals"
      assert class[:uid] == 9_980_101
    end
  end
end
