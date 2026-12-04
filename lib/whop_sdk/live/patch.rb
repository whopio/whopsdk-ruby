# frozen_string_literal: true

module Whop_sdk
  module Live
    # Why a JSON Patch could not be applied: what {StreamOutOfSyncError#error} carries for a
    # `stream.patch` that does not apply to its answer.
    class PatchError < StandardError; end

    # JSON Patch (RFC 6902) for live reads: a `stream.patch` event's operations applied to the answer
    # the stream holds, a document as `JSON.parse` returns it. Every operation is supported: add,
    # remove, replace, move, copy and test.
    #
    # The document is never changed in place. The patched document is a new value that shares every
    # Hash and Array the patch did not touch with the document it came from; each Hash or Array on a
    # changed path is copied once per patch however many operations touch it.
    #
    # A patch that cannot be applied (a path that does not exist, a failed `test`, an operation that
    # is not one of the six) raises {PatchError} and leaves the document as it was.
    #
    # @api private
    module Patch
      # `document` with `operations` applied in order, as a new value; see {Patch}.
      def self.apply(document, operations)
        raise PatchError, "A patch is an array of operations" unless operations.is_a?(Array)

        draft = Draft.new(document)
        operations.each_with_index do |operation, index|
          draft.apply(operation)
        rescue PatchError => e
          raise PatchError, "Operation #{index}: #{e.message}"
        end
        draft.root
      end

      # One patch's document as its operations change it.
      class Draft
        INDEX = /\A(?:0|[1-9][0-9]*)\z/

        attr_reader :root

        def initialize(root)
          @root = root
          # The Hashes and Arrays this patch copied, which later operations may change in place.
          @owned = {}.compare_by_identity
        end

        def apply(operation)
          raise PatchError, "An operation is an object" unless operation.is_a?(Hash)

          path = operation["path"]
          target = pointer(path, "path")
          case operation["op"]
          when "add" then add(target, required(operation))
          when "remove" then remove(target)
          when "replace" then replace(target, required(operation))
          when "move" then move(pointer(operation["from"], "from"), target)
          when "copy" then add(target, copy(get(pointer(operation["from"], "from"))))
          when "test"
            raise PatchError, "The value at #{path} is not the one the test expects" unless get(target) == required(operation)
          else raise PatchError, "\"#{operation["op"]}\" is not an operation"
          end
        end

        private

        def required(operation)
          raise PatchError, "The operation has no value" unless operation.key?("value")

          operation["value"]
        end

        def get(tokens)
          node = @root
          tokens.each do |token|
            raise PatchError, "#{written(tokens)} does not exist" unless node.is_a?(Array) || (node.is_a?(Hash) && node.key?(token))

            node = node[node.is_a?(Array) ? existing_index(node, token) : token]
          end
          node
        end

        def add(tokens, value)
          return @root = value if tokens.empty?

          parent = parent_of(tokens)
          key = tokens.last
          if parent.is_a?(Array)
            parent.insert(insertion_index(parent, key), value)
          else
            parent[key] = value
          end
        end

        def remove(tokens)
          raise PatchError, "The whole document cannot be removed" if tokens.empty?

          parent = parent_of(tokens)
          key = tokens.last
          return parent.delete_at(existing_index(parent, key)) if parent.is_a?(Array)
          raise PatchError, "#{written(tokens)} does not exist" unless parent.key?(key)

          parent.delete(key)
        end

        def replace(tokens, value)
          return @root = value if tokens.empty?

          parent = parent_of(tokens)
          key = tokens.last
          if parent.is_a?(Array)
            parent[existing_index(parent, key)] = value
          elsif parent.key?(key)
            parent[key] = value
          else
            raise PatchError, "#{written(tokens)} does not exist"
          end
        end

        def move(source, target)
          raise PatchError, "A value cannot move into one of its own children" if source.size < target.size && target.first(source.size) == source

          return get(source) if source == target

          add(target, remove(source))
        end

        # A deep copy, so a copied value and its source never share a Hash or Array this patch may
        # change in place.
        def copy(value)
          case value
          when Hash then value.transform_values { |member| copy(member) }
          when Array then value.map { |item| copy(item) }
          else value
          end
        end

        # The Hash or Array that holds `tokens`' last token, copied along the way so it may change in place.
        def parent_of(tokens)
          @root = own(@root, [])
          node = @root
          tokens[0...-1].each_with_index do |token, depth|
            at = node.is_a?(Array) ? existing_index(node, token) : token
            raise PatchError, "#{written(tokens.first(depth + 1))} does not exist" unless node.is_a?(Array) || node.key?(at)

            owned = own(node[at], tokens.first(depth + 1))
            node[at] = owned
            node = owned
          end
          node
        end

        # `node` as a Hash or Array this patch may change: itself once copied, otherwise a copy.
        def own(node, tokens)
          raise PatchError, "#{written(tokens)} is not an object or an array" unless node.is_a?(Hash) || node.is_a?(Array)
          return node if @owned.key?(node)

          copy = node.dup
          @owned[copy] = true
          copy
        end

        # A JSON Pointer (RFC 6901) as its reference tokens: "" is the whole document.
        def pointer(value, member)
          raise PatchError, "The operation's #{member} is not a JSON Pointer" unless value.is_a?(String)
          return [] if value.empty?
          raise PatchError, "#{value} is not a JSON Pointer" unless value.start_with?("/")

          value.split("/", -1).drop(1).map do |token|
            raise PatchError, "#{value} has an escape that is neither ~0 nor ~1" if token.match?(/~(?![01])/)

            token.gsub("~1", "/").gsub("~0", "~")
          end
        end

        # `tokens` written as a JSON Pointer, for an error.
        def written(tokens)
          return '""' if tokens.empty?

          tokens.map { |token| "/#{token.gsub("~", "~0").gsub("/", "~1")}" }.join
        end

        def existing_index(array, token)
          index = index_of(token)
          raise PatchError, "Index #{index} is past the array's end" if index >= array.size

          index
        end

        def insertion_index(array, token)
          return array.size if token == "-"

          index = index_of(token)
          raise PatchError, "Index #{index} is past the array's end" if index > array.size

          index
        end

        def index_of(token)
          raise PatchError, "\"#{token}\" is not an array index" unless token.match?(INDEX)

          Integer(token, 10)
        end
      end

      private_constant :Draft
    end
  end
end
