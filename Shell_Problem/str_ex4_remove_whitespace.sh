#!/bin/bash
read -p "String: " s
echo "${s//[[:space:]]/}"
