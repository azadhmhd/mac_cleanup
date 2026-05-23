#!/bin/bash

echo "=============================="
echo " Dev Storage Cleanup Starting "
echo "=============================="

# Stop Docker safely
echo ""
echo "Stopping Docker..."
pkill Docker 2>/dev/null
pkill -f docker 2>/dev/null
pkill -f containerd 2>/dev/null

# Claude cleanup
echo ""
echo "Cleaning Claude cache..."
rm -rf ~/Library/Application\ Support/Claude/Cache/*
rm -rf ~/Library/Application\ Support/Claude/Code\ Cache/*

# General macOS caches
echo ""
echo "Cleaning macOS user caches..."
rm -rf ~/Library/Caches/*

# Homebrew cleanup
if command -v brew >/dev/null 2>&1; then
  echo ""
  echo "Cleaning Homebrew..."
  brew cleanup -s
  rm -rf $(brew --cache)
fi

# Docker cleanup
if command -v docker >/dev/null 2>&1; then
  echo ""
  echo "Cleaning Docker..."
  docker system prune -a -f
  docker volume prune -f
fi

# npm cache
if command -v npm >/dev/null 2>&1; then
  echo ""
  echo "Cleaning npm cache..."
  npm cache clean --force
fi

# pnpm store cleanup
if command -v pnpm >/dev/null 2>&1; then
  echo ""
  echo "Cleaning pnpm store..."
  pnpm store prune
fi

# uv cache cleanup
if command -v uv >/dev/null 2>&1; then
  echo ""
  echo "Cleaning uv cache..."
  uv cache clean
fi

# Python pip cache
if command -v pip >/dev/null 2>&1; then
  echo ""
  echo "Cleaning pip cache..."
  pip cache purge
fi

# Trash cleanup
echo ""
echo "Emptying Trash..."
rm -rf ~/.Trash/*

echo ""
echo "=============================="
echo " Cleanup Complete "
echo "=============================="

# Disk usage summary
echo ""
df -h /
