# frozen_string_literal: true

require "minitest/autorun"
require_relative "../test_helper"

module Whop_sdk
  # The JSON Patch (RFC 6902) applier `watch` runs on each `stream.patch`, RFC 6902's Appendix A
  # examples among its cases. Each document is frozen all the way down, so a change in place raises.
  class TestLivePatch < Minitest::Test
    def json(value) = JSON.parse(JSON.generate(value))
    def frozen(value) = JSON.parse(JSON.generate(value), freeze: true)
    def apply(document, operations) = Whop_sdk::Live::Patch.apply(document, json(operations))

    {
      "a1_adds_an_object_member" => [
        { foo: "bar" },
        [{ op: "add", path: "/baz", value: "qux" }],
        { baz: "qux", foo: "bar" }
      ],
      "a2_adds_an_array_element" => [
        { foo: %w[bar baz] },
        [{ op: "add", path: "/foo/1", value: "qux" }],
        { foo: %w[bar qux baz] }
      ],
      "a3_removes_an_object_member" => [
        { baz: "qux", foo: "bar" },
        [{ op: "remove", path: "/baz" }],
        { foo: "bar" }
      ],
      "a4_removes_an_array_element" => [
        { foo: %w[bar qux baz] },
        [{ op: "remove", path: "/foo/1" }],
        { foo: %w[bar baz] }
      ],
      "a5_replaces_a_value" => [
        { baz: "qux", foo: "bar" },
        [{ op: "replace", path: "/baz", value: "boo" }],
        { baz: "boo", foo: "bar" }
      ],
      "a6_moves_a_value" => [
        { foo: { bar: "baz", waldo: "fred" }, qux: { corge: "grault" } },
        [{ op: "move", from: "/foo/waldo", path: "/qux/thud" }],
        { foo: { bar: "baz" }, qux: { corge: "grault", thud: "fred" } }
      ],
      "a7_moves_an_array_element" => [
        { foo: %w[all grass cows eat] },
        [{ op: "move", from: "/foo/1", path: "/foo/3" }],
        { foo: %w[all cows eat grass] }
      ],
      "a8_passes_a_test" => [
        { baz: "qux", foo: ["a", 2, "c"] },
        [{ op: "test", path: "/baz", value: "qux" }, { op: "test", path: "/foo/1", value: 2 }],
        { baz: "qux", foo: ["a", 2, "c"] }
      ],
      "a10_adds_a_nested_member_object" => [
        { foo: "bar" },
        [{ op: "add", path: "/child", value: { grandchild: {} } }],
        { foo: "bar", child: { grandchild: {} } }
      ],
      "a11_ignores_unrecognized_members_of_an_operation" => [
        { foo: "bar" },
        [{ op: "add", path: "/baz", value: "qux", xyz: 123 }],
        { foo: "bar", baz: "qux" }
      ],
      "a14_unescapes_tilde_01_as_tilde_1" => [
        { "/": 9, "~1": 10 },
        [{ op: "test", path: "/~01", value: 10 }],
        { "/": 9, "~1": 10 }
      ],
      "a16_appends_an_array_value" => [
        { foo: ["bar"] },
        [{ op: "add", path: "/foo/-", value: %w[abc def] }],
        { foo: ["bar", %w[abc def]] }
      ]
    }.each do |name, (document, operations, expected)|
      define_method(:"test_#{name}") do
        assert_equal json(expected), apply(frozen(document), operations)
      end
    end

    {
      "a9_fails_a_test" => [{ baz: "qux" }, [{ op: "test", path: "/baz", value: "bar" }]],
      "a12_adds_to_a_member_that_does_not_exist" => [{ foo: "bar" }, [{ op: "add", path: "/baz/bat", value: "qux" }]],
      "a15_compares_a_string_with_a_number" => [{ "/": 9, "~1": 10 }, [{ op: "test", path: "/~01", value: "10" }]]
    }.each do |name, (document, operations)|
      define_method(:"test_#{name}") do
        assert_raises(Whop_sdk::Live::PatchError) { apply(frozen(document), operations) }
      end
    end

    def test_copies_a_value_so_changing_the_copy_leaves_the_original
      patched = apply(frozen({ a: { b: [1] } }), [{ op: "copy", from: "/a", path: "/c" }, { op: "add", path: "/c/b/-", value: 2 }])

      assert_equal json({ a: { b: [1] }, c: { b: [1, 2] } }), patched
    end

    def test_moves_a_value_onto_itself_as_no_change
      assert_equal json({ a: 1 }), apply(frozen({ a: 1 }), [{ op: "move", from: "/a", path: "/a" }])
    end

    def test_replaces_and_adds_at_the_whole_document
      assert_equal json({ b: 2 }), apply(json({ a: 1 }), [{ op: "replace", path: "", value: { b: 2 } }])
      assert_equal [1], apply(json({ a: 1 }), [{ op: "add", path: "", value: [1] }])
    end

    def test_rolls_a_window_removing_the_first_point_changing_one_and_appending_another_as_one_patch
      points = [1, 2, 3, 4].map { |day| { day:, value: day * 10 } }
      document = frozen({ data: { points:, total: 100 }, meta: { currency: "usd" } })

      operations = [
        { op: "remove", path: "/data/points/0" },
        { op: "replace", path: "/data/points/2/value", value: 45 },
        { op: "add", path: "/data/points/-", value: { day: 5, value: 50 } },
        { op: "replace", path: "/data/total", value: 145 }
      ]

      patched = apply(document, operations)

      assert_equal json([{ day: 2, value: 20 }, { day: 3, value: 30 }, { day: 4, value: 45 }, { day: 5, value: 50 }]),
                   patched["data"]["points"]
      assert_equal 145, patched["data"]["total"]
      assert_equal 4, document["data"]["points"].size
    end

    def test_shares_what_the_patch_did_not_touch_and_copies_only_along_the_paths_it_changed
      document = frozen({ data: { points: [{ value: 1 }, { value: 2 }], untouched: { deep: [1] } }, meta: {} })

      operations = [
        { op: "replace", path: "/data/points/1/value", value: 3 },
        { op: "replace", path: "/data/points/0/value", value: 4 }
      ]

      patched = apply(document, operations)

      refute_same document, patched
      refute_same document["data"], patched["data"]
      refute_same document["data"]["points"], patched["data"]["points"]
      assert_same document["data"]["untouched"], patched["data"]["untouched"]
      assert_same document["meta"], patched["meta"]
      assert_equal json([{ value: 1 }, { value: 2 }]), document["data"]["points"]
      assert_equal json([{ value: 4 }, { value: 3 }]), patched["data"]["points"]
    end

    def test_leaves_the_document_as_it_was_when_an_operation_fails_partway
      document = json({ a: [1, 2] })

      raised = assert_raises(Whop_sdk::Live::PatchError) do
        apply(document, [{ op: "add", path: "/a/-", value: 3 }, { op: "remove", path: "/missing" }])
      end

      assert_match(/\AOperation 1: /, raised.message)
      assert_equal json({ a: [1, 2] }), document
    end

    def test_names_the_value_that_is_not_a_container_when_a_path_goes_through_one
      through_a_number = assert_raises(Whop_sdk::Live::PatchError) { apply(json({ a: { b: 1 } }), [{ op: "add", path: "/a/b/c", value: 2 }]) }
      through_the_document = assert_raises(Whop_sdk::Live::PatchError) { apply(1, [{ op: "add", path: "/a", value: 2 }]) }

      assert_equal "Operation 0: /a/b is not an object or an array", through_a_number.message
      assert_equal 'Operation 0: "" is not an object or an array', through_the_document.message
    end

    {
      "a_patch_that_is_not_an_array" => { op: "add", path: "/a", value: 1 },
      "an_operation_that_is_not_an_object" => ["add"],
      "an_unknown_operation" => [{ op: "merge", path: "/a", value: 1 }],
      "an_add_without_a_value" => [{ op: "add", path: "/a" }],
      "a_path_that_is_not_a_json_pointer" => [{ op: "add", path: "a", value: 1 }],
      "an_index_with_a_leading_zero" => [{ op: "replace", path: "/list/01", value: 1 }],
      "an_index_past_the_end" => [{ op: "add", path: "/list/3", value: 1 }],
      "a_replace_of_a_member_that_does_not_exist" => [{ op: "replace", path: "/missing", value: 1 }],
      "removing_the_whole_document" => [{ op: "remove", path: "" }],
      "moving_a_value_into_its_own_child" => [{ op: "move", from: "/list", path: "/list/0" }],
      "moving_a_member_that_does_not_exist_onto_itself" => [{ op: "move", from: "/missing", path: "/missing" }],
      "moving_an_index_past_the_end_onto_itself" => [{ op: "move", from: "/list/2", path: "/list/2" }],
      "a_bad_escape" => [{ op: "add", path: "/a~2", value: 1 }]
    }.each do |name, operations|
      define_method(:"test_refuses_#{name}") do
        assert_raises(Whop_sdk::Live::PatchError) { apply(frozen({ list: [1, 2] }), operations) }
      end
    end
  end
end
