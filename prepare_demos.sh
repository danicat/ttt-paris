#!/bin/bash

# Loop through all files matching DEMO*.md
for file in DEMO*.md; do
  # Check if file exists to handle case where no match is found
  [ -e "$file" ] || continue

  # Extract filename without extension (e.g., DEMO01)
  filename=$(basename "$file" .md)

  # Convert to lowercase for the folder name (e.g., demo01)
  dirname=$(echo "$filename" | tr '[:upper:]' '[:lower:]')

  # Remove directory if it exists
  if [ -d "$dirname" ]; then
    echo "Removing existing directory: $dirname"
    rm -rf "$dirname"
  fi

  # Create the directory
  echo "Creating directory: $dirname"
  mkdir "$dirname"

  # Copy the file to the new directory as PROMPT.md
  echo "Copying $file to $dirname/PROMPT.md"
  cp "$file" "$dirname/PROMPT.md"

  # Create .gemini directory
  mkdir -p "$dirname/.gemini"

  # Determine settings
  hooks_enabled="false"
  allowed_exts="[]"
  tools_section=""

  if [ "$dirname" == "demo03" ]; then
    hooks_enabled="true"
    allowed_exts='["godoctor"]'
    tools_section=',
  "tools": {
    "core": [
      "run_shell_command"
    ]
  }'
  fi

  # Create settings.json to disable/configure skills and extensions
  cat <<EOF > "$dirname/.gemini/settings.json"
{
  "skills": {
    "enabled": false
  },
  "hooksConfig": {
    "enabled": $hooks_enabled
  },
  "security": {
    "blockGitExtensions": true,
    "allowedExtensions": $allowed_exts
  }$tools_section
}
EOF
  echo "Created $dirname/.gemini/settings.json (allowedExtensions: $allowed_exts)"
done
