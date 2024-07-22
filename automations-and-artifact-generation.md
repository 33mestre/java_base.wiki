# Automations and Artifact Generation

The CI/CD pipeline for the Currency Conversion API includes various automations to streamline the development process and ensure consistency. Below are the key automations and artifact generation steps included in the pipeline.

## PlantUML Diagrams

PlantUML diagrams are generated automatically as part of the CI/CD process. The diagrams are rendered and committed to the repository to keep the documentation up-to-date.

## Documentation Generation

The pipeline generates several documentation files, including `CHANGELOG.md`, `.env`, `DIRECTORY.md`, `swagger.json`, `swagger.yaml`, and Java documentation in Markdown format. These files are automatically updated and committed to the repository if there are changes.

## Maven Package Caching

Maven dependencies are cached to speed up the build process. The cache is created based on the `pom.xml` file, and the dependencies are restored from the cache if available.

## Python Script for Markdown Table Adjustment

A Python script is used to adjust the Markdown table in the generated documentation. This ensures the table format is correct and consistent.

## Artifact Upload

The pipeline includes steps to upload various artifacts to the repository if they have changed. This includes documentation files and PlantUML diagrams.

## Cleanup

The local Maven repository is cleaned up as part of the pipeline to free up space and ensure a clean build environment.

## Example Artifacts

### CHANGELOG.md

The `CHANGELOG.md` file is automatically updated with the latest changes based on commit messages.

### .env

The `.env` file is updated with the latest environment variables required for the project.

### DIRECTORY.md

The `DIRECTORY.md` file is generated to provide an overview of the project directory structure.

### swagger.json and swagger.yaml

The `swagger.json` and `swagger.yaml` files are generated to provide OpenAPI specifications for the API.

### Java Documentation in Markdown

The Java documentation is generated in Markdown format using the Dokka plugin. This documentation is committed to the `docs/site` directory.

## Example Python Script for Markdown Table Adjustment

```python
import re
import os

def adjust_markdown_table(input_file, output_file):
    with open(input_file, 'r', encoding='utf-8') as file:
        lines = file.readlines()

    table_start = False
    adjusted_lines = []
    for line in lines:
        if '| Name |' in line:
            adjusted_lines.append('| Name | Description |\n')
            adjusted_lines.append('|---|---|\n')
            table_start = True
        elif table_start and '|---|' in line:
            continue
        elif table_start:
            match = re.match(r'\|\s*\[(.*)\]\((.*)\)\s*\|\s*(.*)\|?', line)
            if match:
                name = match.group(1)
                link = match.group(2)
                description = match.group(3).strip() if match.group(3) else ''
                adjusted_line = f"| [{name}]({link}) | {description} |\n"
                adjusted_lines.append(adjusted_line)
            else:
                if line.strip() == '':
                    table_start = False
                adjusted_lines.append(line)
        else:
            adjusted_lines.append(line)

    with open(output_file, 'w', encoding='utf-8') as file:
        file.writelines(adjusted_lines)
    print(f"Markdown table adjusted and saved to {output_file}")

docs_path = 'docs/site'
input_md = os.path.join(docs_path, 'index.md')
temp_md = os.path.join(docs_path, 'index2.md')

os.rename(input_md, temp_md)
print(f"Renamed {input_md} to {temp_md}")

adjust_markdown_table(temp_md, input_md)

os.remove(temp_md)
print(f"Deleted temporary file {temp_md}")
```
