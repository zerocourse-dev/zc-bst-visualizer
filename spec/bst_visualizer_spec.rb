# frozen_string_literal: true

RSpec.describe BSTVisualizer do
  let(:viz) { BSTVisualizer.new }

  # Helper to build a BST from an array of values
  def build_bst(values)
    root = nil
    values.each { |v| root = viz.bst_insert(root, v) }
    root
  end

  # Helper to build an AVL tree from an array of values
  def build_avl(values)
    root = nil
    values.each { |v| root = viz.avl_insert(root, v) }
    root
  end

  describe "#bst_insert" do
    it "creates a new node when root is nil" do
      root = viz.bst_insert(nil, 10)
      expect(root.value).to eq(10)
      expect(root.left).to be_nil
      expect(root.right).to be_nil
    end

    it "inserts smaller values to the left" do
      root = build_bst([10, 5])
      expect(root.left.value).to eq(5)
    end

    it "inserts larger values to the right" do
      root = build_bst([10, 15])
      expect(root.right.value).to eq(15)
    end

    it "ignores duplicate values" do
      root = build_bst([10, 5, 10])
      expect(viz.inorder(root)).to eq([5, 10])
    end
  end

  describe "#bst_delete" do
    it "returns nil when deleting from an empty tree" do
      expect(viz.bst_delete(nil, 10)).to be_nil
    end

    it "deletes a leaf node" do
      root = build_bst([10, 5, 15])
      root = viz.bst_delete(root, 5)
      expect(viz.inorder(root)).to eq([10, 15])
    end

    it "deletes a node with one child" do
      root = build_bst([10, 5, 15, 3])
      root = viz.bst_delete(root, 5)
      expect(viz.inorder(root)).to eq([3, 10, 15])
    end

    it "deletes a node with two children using in-order successor" do
      root = build_bst([10, 5, 15, 3, 7, 12, 20])
      root = viz.bst_delete(root, 10)
      expect(viz.inorder(root)).to eq([3, 5, 7, 12, 15, 20])
      expect(root.value).to eq(12)
    end

    it "deletes the root when it is the only node" do
      root = build_bst([10])
      root = viz.bst_delete(root, 10)
      expect(root).to be_nil
    end
  end

  describe "#search" do
    let(:root) { build_bst([10, 5, 15, 3, 7]) }

    it "returns true for existing values" do
      expect(viz.search(root, 10)).to be true
      expect(viz.search(root, 3)).to be true
      expect(viz.search(root, 7)).to be true
    end

    it "returns false for missing values" do
      expect(viz.search(root, 99)).to be false
      expect(viz.search(root, 0)).to be false
    end

    it "returns false for nil root" do
      expect(viz.search(nil, 10)).to be false
    end
  end

  describe "#inorder" do
    it "returns values in sorted order" do
      root = build_bst([10, 5, 15, 3, 7])
      expect(viz.inorder(root)).to eq([3, 5, 7, 10, 15])
    end

    it "returns an empty array for nil root" do
      expect(viz.inorder(nil)).to eq([])
    end

    it "handles a single node" do
      root = build_bst([42])
      expect(viz.inorder(root)).to eq([42])
    end
  end

  describe "#preorder" do
    it "returns values in root-left-right order" do
      root = build_bst([10, 5, 15, 3, 7])
      expect(viz.preorder(root)).to eq([10, 5, 3, 7, 15])
    end

    it "returns an empty array for nil root" do
      expect(viz.preorder(nil)).to eq([])
    end
  end

  describe "#level_order" do
    it "returns values level by level" do
      root = build_bst([10, 5, 15, 3, 7])
      expect(viz.level_order(root)).to eq([10, 5, 15, 3, 7])
    end

    it "returns an empty array for nil root" do
      expect(viz.level_order(nil)).to eq([])
    end

    it "handles a left-skewed tree" do
      root = build_bst([5, 4, 3])
      expect(viz.level_order(root)).to eq([5, 4, 3])
    end
  end

  describe "#height" do
    it "returns 0 for nil" do
      expect(viz.height(nil)).to eq(0)
    end

    it "returns correct height for a balanced tree" do
      root = build_bst([10, 5, 15, 3, 7, 12, 20])
      expect(viz.height(root)).to eq(3)
    end
  end

  describe "#balanced?" do
    it "returns true for nil (empty tree)" do
      expect(viz.balanced?(nil)).to be true
    end

    it "returns true for a balanced tree" do
      root = build_bst([10, 5, 15, 3, 7, 12, 20])
      expect(viz.balanced?(root)).to be true
    end

    it "returns false for a skewed tree" do
      root = build_bst([1, 2, 3, 4, 5])
      expect(viz.balanced?(root)).to be false
    end
  end

  describe "#avl_insert" do
    it "creates a single-node tree" do
      root = viz.avl_insert(nil, 10)
      expect(root.value).to eq(10)
    end

    it "maintains balance after sorted insertions" do
      root = build_avl([1, 2, 3, 4, 5, 6, 7])
      expect(viz.balanced?(root)).to be true
      expect(viz.inorder(root)).to eq([1, 2, 3, 4, 5, 6, 7])
    end

    it "maintains balance after reverse-sorted insertions" do
      root = build_avl([7, 6, 5, 4, 3, 2, 1])
      expect(viz.balanced?(root)).to be true
      expect(viz.inorder(root)).to eq([1, 2, 3, 4, 5, 6, 7])
    end

    it "produces a much shorter tree than BST for sorted input" do
      bst_root = build_bst((1..7).to_a)
      avl_root = build_avl((1..7).to_a)
      expect(viz.height(bst_root)).to eq(7)
      expect(viz.height(avl_root)).to be <= 3
    end

    it "ignores duplicate values" do
      root = build_avl([5, 3, 7, 5, 3])
      expect(viz.inorder(root)).to eq([3, 5, 7])
      expect(viz.balanced?(root)).to be true
    end
  end

  describe "#avl_delete" do
    it "maintains balance after deletions" do
      root = build_avl([1, 2, 3, 4, 5, 6, 7])
      root = viz.avl_delete(root, 1)
      root = viz.avl_delete(root, 2)
      expect(viz.balanced?(root)).to be true
      expect(viz.inorder(root)).to eq([3, 4, 5, 6, 7])
    end
  end

  describe "AVL vs BST comparison" do
    it "AVL tree has O(log n) height for sorted input" do
      avl_root = build_avl((1..15).to_a)
      expect(viz.height(avl_root)).to be <= 4
      expect(viz.balanced?(avl_root)).to be true
    end

    it "BST degrades to O(n) height for sorted input" do
      bst_root = build_bst((1..15).to_a)
      expect(viz.height(bst_root)).to eq(15)
      expect(viz.balanced?(bst_root)).to be false
    end
  end

  describe "#to_ascii" do
    it "produces a string containing all node values with connectors" do
      root = build_bst([10, 5, 15])
      output = viz.to_ascii(root)
      expect(output).to include("10")
      expect(output).to include("5")
      expect(output).to include("15")
      expect(output).to include("/")
      expect(output).to include("\\")
    end
  end

  describe "#compare" do
    it "returns a string with both BST and AVL representations" do
      output = viz.compare([1, 2, 3, 4, 5])
      expect(output).to include("BST")
      expect(output).to include("AVL")
      expect(output).to include("height")
    end

    it "shows different heights for sorted input" do
      output = viz.compare([1, 2, 3, 4, 5, 6, 7])
      expect(output).to include("height: 7")
      expect(output).to match(/height: [23]/)
    end
  end
end
