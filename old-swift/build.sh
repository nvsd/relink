#!/bin/sh
# Compiles the original Swift version to ./Relink.
cd "$(dirname "$0")" && swiftc -O main.swift -o Relink
