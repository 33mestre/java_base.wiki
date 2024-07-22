# .gitignore, .editorconfig and project.properties

## .gitignore

The `.gitignore` file is used to specify which files or directories Git should ignore. This is useful to prevent temporary files, logs, compiled dependencies, and other artifacts that do not need to be versioned from being added to the repository.

Example .gitignore configuration:

```yml
# Maven
target/
!.mvn/wrapper/maven-wrapper.jar

# IDEs and editors
.idea
*.iml
.vscode/
*.sublime-workspace
.classpath
.factorypath
.project

# Logs
logs/
*.log

# Java
*.class

# MAC OS
.DS_Store

# Eclipse
.metadata/
.settings/
bin/
tmp/
*.tmp
*.bak
*.swp
*~.nib
local.properties
.recommenders

# Intellij
*.ipr
*.iws
*.idea/
*.iml
out/

# VS Code
.vscode/

# Other
*.local
node_modules/
npm-debug.log
yarn-error.log
.env.local
.env.development.local
.env.test.local
.env.production.local

**/venv/
````

## .editorconfig

The `.editorconfig` file is used to maintain consistent coding styles between different editors and IDEs. Here is an example configuration for a Java project:

```yml
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true

[*.java]
indent_style = space
indent_size = 4

[*.xml]
indent_style = space
indent_size = 2
```

## project.properties

The `project.properties` file contains project-specific settings and metadata. This file helps manage various configurations such as internationalization (i18n), project identification, and Git repository details.

Example project.properties configuration:

```properties
PROJECT_ID=java_base
i18n=en
GITHUB_REPO_USER=33mestre
GITHUB_REPO_NAME=java_base
```

- `PROJECT_ID`: Defines the project identifier.
- `i18n`: Specifies the internationalization setting for the project.
- `GITHUB_REPO_USER`: Indicates the GitHub user associated with the project repository.
- `GITHUB_REPO_NAME`: Specifies the name of the GitHub repository.

These properties are used to maintain consistency and manage project-specific configurations across different environments.
