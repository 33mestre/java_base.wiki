# .env File and Travis CI Settings

## .env

The `.env` file is used to define environment variables that are required for the application. This file is typically used to configure environment-specific settings. The `.env` file is generated automatically with each push to the main branch through the CI/CD process. It is used by the `pom.xml` file to determine the version of the JAR generated for the application.

Example .env file:

.env
PROJECT_VERSION=1.0.0

## .travis.yml

The `.travis.yml` file is used to configure Travis CI, a continuous integration service. This file defines the build and test processes for the project. It specifies the operating system, programming language, JDK version, and the steps required to build and test the project. Travis CI helps automate the process of testing and deploying code, ensuring that each change is validated before being merged into the main branch.

Example .travis.yml configuration:

```yml
# ---------------------------------
#    _____ __         __                    ______                          _
#   / ___// /_  ___  / /________  ____     / ____/__  ______________ ______(_)
#   \__ \/ __ \/ _ \/ / ___/ __ \/ __ \   / /_  / _ \/ ___/ ___/ __ `/ ___/ /
#  ___/ / / / /  __/ (__  ) /_/ / / / /  / __/ /  __/ /  / /  / /_/ / /  / /
# /____/_/ /_/\___/_/____/\____/_/ /_/  /_/    \___/_/  /_/   \__,_/_/  /_/
# ---------------------------------
# Currency Conversion API
# Travis CI configuration file (.travis.yml)
# - Defines the Ubuntu distribution as Bionic (18.04 LTS)
# - Sets up the build environment to use Java with JDK 17
# - Runs the build and tests only on the master branch
# - Caches Maven dependencies to speed up future builds
# - Installs project dependencies and runs tests
# ---------------------------------

# Defines the Ubuntu distribution
dist: bionic

# Defines the programming language as Java
language: java

# Defines the JDK version
jdk:
  - openjdk17

# Defines the branches to run the build on
branches:
  only:
  - master

# Caches Maven dependencies
cache:
  directories:
    - $HOME/.m2

# Runs the build and tests
script:
  - mvn clean install -DskipTests
  - mvn test
```