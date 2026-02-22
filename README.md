# BST Visualizer

A ZeroCourse project for Course 2.2: Trees and Priority Queues (Week 2).

## What You'll Build

Implement a `BSTVisualizer` class with Binary Search Tree and AVL tree operations, plus ASCII visualization:

| Method | Description |
|--------|-------------|
| `bst_insert(root, value)` | Insert a value into a BST (no balancing) |
| `bst_delete(root, value)` | Delete a value from a BST |
| `search(root, value)` | Search for a value (true/false) |
| `inorder(root)` | In-order traversal (sorted array) |
| `preorder(root)` | Pre-order traversal |
| `level_order(root)` | Level-order / BFS traversal |
| `height(root)` | Height of the tree (0 for nil) |
| `balanced?(root)` | Check if all subtrees are balanced |
| `avl_insert(root, value)` | Insert with AVL self-balancing |
| `avl_delete(root, value)` | Delete with AVL self-balancing |
| `to_ascii(root)` | Generate ASCII art of the tree |
| `compare(values)` | Compare BST vs AVL for the same input |

## Design

All methods are **stateless** — they take a `root` node as input and return a (possibly new) root. The `Node` class is pre-built with `value`, `left`, `right`, and `height` fields.

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/bst_visualizer.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `bst_insert` and `search` — these are the foundations.
- Then implement `inorder`, `preorder`, and `level_order` (all recursive except level_order which uses a queue).
- `height` and `balanced?` are recursive one-liners.
- `bst_delete` has three cases: leaf, one child, two children (use in-order successor).
- For AVL: implement `rotate_left`, `rotate_right`, `balance_factor`, `update_height` first.
- `avl_insert` = `bst_insert` + check balance factor + rotate if needed.
- `to_ascii` is the most creative method — there are many valid approaches.

## AVL Rotation Refresher

Balance factor = height(left) - height(right). Rebalance when |balance_factor| > 1:

- **LL case** (balance > 1, value < left.value): rotate right
- **RR case** (balance < -1, value > right.value): rotate left
- **LR case** (balance > 1, value > left.value): rotate left child left, then rotate right
- **RL case** (balance < -1, value < right.value): rotate right child right, then rotate left

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "avl_insert"  # Run only specific tests
```
