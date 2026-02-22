# frozen_string_literal: true

# BST Visualizer
#
# Implement a Binary Search Tree (BST) and AVL tree with ASCII visualization.
# All methods are stateless — they take a root node and return a (possibly new) root.
# The Node class is pre-built for you.
#
# Hint: Start with bst_insert and search, then inorder/preorder/level_order,
# then height and balanced?, then bst_delete, then AVL operations, and finally to_ascii.

class BSTVisualizer
  # Pre-built Node class — do NOT modify
  Node = Struct.new(:value, :left, :right, :height, keyword_init: true) do
    def initialize(value:, left: nil, right: nil, height: 1)
      super(value: value, left: left, right: right, height: height)
    end
  end

  # Insert a value into a BST (no balancing).
  # Duplicates are ignored (return tree unchanged).
  #
  # @param root [Node, nil] the root of the tree
  # @param value [Comparable] the value to insert
  # @return [Node] the (possibly new) root
  #
  # Example:
  #   root = bst_insert(nil, 10)      #=> Node(value: 10)
  #   root = bst_insert(root, 5)      #=> Node(value: 10, left: Node(value: 5))
  def bst_insert(root, value)
    raise NotImplementedError, "Implement bst_insert"
  end

  # Delete a value from a BST (no balancing).
  # Handles three cases: leaf node, one child, two children (in-order successor).
  #
  # @param root [Node, nil] the root of the tree
  # @param value [Comparable] the value to delete
  # @return [Node, nil] the (possibly new) root
  #
  # Example:
  #   root = bst_delete(root, 5)
  def bst_delete(root, value)
    raise NotImplementedError, "Implement bst_delete"
  end

  # Search for a value in the tree.
  #
  # @param root [Node, nil] the root of the tree
  # @param value [Comparable] the value to find
  # @return [Boolean] true if found, false otherwise
  #
  # Example:
  #   search(root, 10)  #=> true
  #   search(root, 99)  #=> false
  def search(root, value)
    raise NotImplementedError, "Implement search"
  end

  # Return an array of values in in-order traversal (left, root, right).
  #
  # @param root [Node, nil] the root of the tree
  # @return [Array<Comparable>] values in sorted order
  #
  # Example:
  #   inorder(root)  #=> [1, 3, 5, 7, 10]
  def inorder(root)
    raise NotImplementedError, "Implement inorder"
  end

  # Return an array of values in pre-order traversal (root, left, right).
  #
  # @param root [Node, nil] the root of the tree
  # @return [Array<Comparable>] values in pre-order
  #
  # Example:
  #   preorder(root)  #=> [5, 3, 1, 7, 10]
  def preorder(root)
    raise NotImplementedError, "Implement preorder"
  end

  # Return an array of values in level-order traversal (breadth-first).
  #
  # @param root [Node, nil] the root of the tree
  # @return [Array<Comparable>] values level by level
  #
  # Example:
  #   level_order(root)  #=> [5, 3, 7, 1, 10]
  def level_order(root)
    raise NotImplementedError, "Implement level_order"
  end

  # Return the height of the tree (0 for nil).
  #
  # @param root [Node, nil] the root of the tree
  # @return [Integer] the height
  #
  # Example:
  #   height(nil)   #=> 0
  #   height(leaf)  #=> 1
  def height(root)
    raise NotImplementedError, "Implement height"
  end

  # Check if the tree is balanced (all subtrees have height difference <= 1).
  #
  # @param root [Node, nil] the root of the tree
  # @return [Boolean] true if balanced
  #
  # Example:
  #   balanced?(avl_root)  #=> true
  def balanced?(root)
    raise NotImplementedError, "Implement balanced?"
  end

  # Insert a value into an AVL tree (self-balancing BST).
  # After insertion, perform rotations to maintain balance.
  # Duplicates are ignored (return tree unchanged).
  #
  # Rotation cases:
  #   - Left-Left (LL): single right rotation
  #   - Right-Right (RR): single left rotation
  #   - Left-Right (LR): left rotate left child, then right rotate root
  #   - Right-Left (RL): right rotate right child, then left rotate root
  #
  # @param root [Node, nil] the root of the tree
  # @param value [Comparable] the value to insert
  # @return [Node] the (possibly new) root
  def avl_insert(root, value)
    raise NotImplementedError, "Implement avl_insert"
  end

  # Delete a value from an AVL tree (self-balancing).
  # After deletion, perform rotations to maintain balance.
  #
  # @param root [Node, nil] the root of the tree
  # @param value [Comparable] the value to delete
  # @return [Node, nil] the (possibly new) root
  def avl_delete(root, value)
    raise NotImplementedError, "Implement avl_delete"
  end

  # Generate a multi-line ASCII art representation of the tree.
  # Each node shows its value, with / and \ connectors to children.
  #
  # @param root [Node, nil] the root of the tree
  # @return [String] the ASCII art string
  #
  # Example output for a tree with root 5, left 3, right 7:
  #     5
  #    / \
  #   3   7
  def to_ascii(root)
    raise NotImplementedError, "Implement to_ascii"
  end

  # Build both a BST and AVL tree from the same values, then return
  # a comparison string showing both trees and their heights.
  #
  # @param values [Array<Comparable>] values to insert in order
  # @return [String] a formatted comparison of BST vs AVL
  #
  # Example:
  #   compare([1, 2, 3, 4, 5])
  #   #=> "BST (height: 5):\n...\n\nAVL (height: 3):\n..."
  def compare(values)
    raise NotImplementedError, "Implement compare"
  end

  private

  # Rotate the subtree right around the given root.
  #
  # @param root [Node] the root to rotate around
  # @return [Node] the new root after rotation
  def rotate_right(root)
    raise NotImplementedError, "Implement rotate_right"
  end

  # Rotate the subtree left around the given root.
  #
  # @param root [Node] the root to rotate around
  # @return [Node] the new root after rotation
  def rotate_left(root)
    raise NotImplementedError, "Implement rotate_left"
  end

  # Return the balance factor (left height - right height) of a node.
  #
  # @param node [Node, nil] the node to check
  # @return [Integer] the balance factor
  def balance_factor(node)
    raise NotImplementedError, "Implement balance_factor"
  end

  # Update the height field of a node based on its children.
  #
  # @param node [Node] the node to update
  def update_height(node)
    raise NotImplementedError, "Implement update_height"
  end

  # Find the node with the minimum value in a subtree.
  #
  # @param node [Node] the root of the subtree
  # @return [Node] the node with the smallest value
  def min_node(node)
    raise NotImplementedError, "Implement min_node"
  end
end
