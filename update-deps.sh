#!/bin/bash
# Script to update all dependencies to latest versions

set -e

echo "Updating all dependencies to latest versions..."

# Update all dependencies
yarn up '*'

echo "Dependencies updated successfully!"
echo ""
echo "Running typecheck..."
yarn typecheck

echo "Running build..."
yarn build

echo "Running linter..."
yarn lint

echo "Testing dev script..."
yarn dev

echo ""
echo "All checks passed! Dependencies are up to date and code works correctly."
