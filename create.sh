#!/bin/bash

# Define os nomes de arquivos Markdown
md_files=(
    "overview.md"
    "project-objectives.md"
    "scope-and-functionalities.md"
    "initial-configurations.md"
    "installation-instructions.md"
    "docker-configuration.md"
    "folder-structure.md"
    "project-architecture.md"
    "development-flow.md"
    "contributions.md"
    "guide-for-contributors.md"
    "openapi-specification.md"
    "api-documentation-with-swagger.md"
    "endpoint-description.md"
    "database-management.md"
    "testing-strategies.md"
    "testing-tools.md"
    "ci-cd-pipeline.md"
    "automations-and-artifact-generation.md"
    "gitignore-and-editorconfig.md"
    "maven-wrapper-and-application-properties.md"
    "env-file-and-travis-ci-settings.md"
    "code-standards-and-security.md"
    "monitoring-and-logging-practices.md"
    "licensing-and-terms-of-use.md"
    "contributors-and-authors.md"
    "code-of-conduct.md"
    "future-plans.md"
    "improvement-proposals.md"
    "external-links-and-references.md"
)

# Cria cada arquivo MD com um cabeçalho básico
for md_file in "${md_files[@]}"; do
    title=${md_file%.md}  # Remove a extensão .md para usar como título
    title="${title//[-_]/ }"  # Substitui traços e underlines por espaços
    title="$(tr '[:lower:]' '[:upper:]' <<< ${title:0:1})${title:1}"  # Capitaliza a primeira letra
    echo -e "# $title\n\nThis section is about $title." > "$md_file"
    echo "Created $md_file"
done

echo "All Markdown files have been created."
