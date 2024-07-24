# Overview

## Introduction

The Currency Conversion API is a Java-based REST API designed for currency conversion. This project serves as an educational and reference Java project maintained on GitHub. It demonstrates key concepts of API development, including integration with external services, data persistence using an embedded database, and route management with Apache Camel. The entire project is containerized using Docker for ease of deployment and scalability. The project is designed to be easily extensible, maintainable, and deployable across various environments, including Windows, Linux, and Unix.

## Purpose

The primary purpose of this project is to provide a robust, scalable, and well-documented API for currency conversion. It is intended to serve as a base project for Java developers, showcasing best practices in software development, continuous integration, and continuous delivery (CI/CD).

## Functionality

The Currency Conversion API offers the following functionalities:
- **Currency Pair Conversion:** Accepts a currency pair as input (e.g., USD to BRL) and returns the conversion rate.
- **External API Integration:** Uses the Exchange Rate API to fetch the conversion rate between the provided currencies.
- **Data Persistence:** Stores the date, time, obtained conversion rate, and input currencies in an embedded database.
- **Dockerized Deployment:** The API is containerized using Docker, ensuring consistency across different environments.

## Technology Stack

- **Programming Language:** Java
- **API Framework:** Spring Boot (or any chosen REST framework)
- **Database:** Embedded database (e.g., H2)
- **Containerization:** Docker
- **Integration Framework:** Apache Camel for managing routes and integration with external services
- **CI/CD:** GitHub Actions for automated testing, building, and deployment

## Key Features

- **Readability and Modularity:** The code is structured to be easily readable and maintainable.
- **Scalability:** Designed to handle growing amounts of work.
- **Robustness:** Includes comprehensive unit tests to ensure the API functions correctly.
- **Best Practices:** Adheres to good software development practices and standards.
- **Automated Documentation and Changelog Generation:** CI/CD pipeline generates necessary documentation and manages changelog updates.

## Getting Started

### Unix / Linux Environment

1. **Set Permissions:**
    ```bash
    chmod +x index.sh
    chmod +x scripts/*.sh
    ```

2. **Start Server:**
    ```bash
    bash server.sh
    ```

3. **Access Client:**
    ```bash
    bash console.sh
    ```

4. **List Data:**
    ```bash
    bash db.sh
    ```

### MS Windows Environment

1. **Start Server:**
    ```bash
    server.bat
    ```

2. **Access Client:**
    ```bash
    console.bat
    ```

3. **List Data:**
    ```bash
    db.bat
    ```

## CI/CD Pipeline

The project includes a GitHub Actions workflow for CI/CD, which:
- Sets up the Java environment with JDK 17.
- Installs necessary dependencies and tools (e.g., Groovy, Maven).
- Generates documentation and artifacts (e.g., SVG images for Markdown, Swagger documentation).
- Runs tests and ensures code quality.
- Deploys the application using Docker.

## Conclusion

The Currency Conversion API project is a comprehensive example of modern Java application development, demonstrating integration with external services, use of Docker for containerization, and implementation of a robust CI/CD pipeline. It is designed to be a useful resource for Java developers looking to understand and implement similar functionalities in their projects.

---

# Wiki Menu

[Wiki Main Page](home)

## 1. Introduction to the Project
- **Overview**.
- [Project Objectives](project-objectives): Enumeration of the main objectives that the project aims to achieve.
- [Scope and Functionalities](scope-and-functionalities): Description of the main functionalities offered by the project and its scope of operation.

## 2. Configuration and Installation
- [Initial Configurations](initial-configurations): Steps required to set up the development or production environment.
- [Installation Instructions](installation-instructions): Detailed procedures for installing the project in different environments.
- [Docker Configuration](docker-configuration): Specifications on how to configure and use Docker for the project.

## 3. Project Structure
- [Folder Structure](./../blob/master/DIRECTORY.md): Description of the organization of the project directories.
- [Project Architecture](./../blob/master/ARCHITECTURE.md): Explanation of the architecture used, including design patterns and technical decisions.

## 4. Development
- [Development Flow](development-flow): Description of the development process adopted, including planning, coding, and review stages.
- [Apache Camel Integration](apache-camel-integration): Guide on integrating Apache Camel into the project, including configuration and usage.
- [Contributors and Authors](./../blob/master/AUTHORS.md): Recognition of the contributors to the project.
- [Contributions](./../blob/master/CONTRIBUTING.md): Guidelines on how to contribute to the project, including code standards and pull request requirements, tips and best practices.
- [Code of Conduct](./../blob/master/CODE_OF_CONDUCT.md): Behavioral guidelines expected for the project community.

## 5. API and Documentation
- [OpenAPI Specification](openapi-specification): Details about the OpenAPI specification used to document the API endpoints.
- [API Documentation with Swagger](api-documentation-with-swagger): Information on how to access and use the interactive API documentation generated by Swagger.
- [Javadoc Documentation](javadoc-documentation): Information on the Javadoc documentation generated for the project.

## 6. Endpoints and Database
- [Endpoint Description](endpoint-description): Details of the available API endpoints, including methods, parameters, and usage examples.
- [Database Management](database-management): Strategies and practices for efficient management of the database used by the project.

## 7. Testing
- [Testing Strategies](testing-strategies): Approach and methods used to test the software, including unit, integration, and E2E tests.
- [Testing Tools](testing-tools): Description of the testing tools used in the project and how to configure them.

## 8. CI/CD and Automations
- [CI/CD Pipeline](ci-cd-pipeline): Explanation of the continuous integration and delivery pipeline, detailing each stage and its function.
- [Automations and Artifact Generation](automations-and-artifact-generation): Description of the automations incorporated into the CI/CD, including documentation generation and build artifacts.

## 9. Configuration Files
- [.gitignore, .editorconfig and project.properties](gitignore-and-editorconfig-and-project-properties): Utility of these files to maintain code consistency and quality.
- [Maven Wrapper and application.properties](maven-wrapper-and-application-properties): Explanation of how these files help standardize the development environment.
- [.env File and Travis CI Settings](env-file-and-travis-ci-settings): Use of these files to configure the environment and CI integrations.

## 10. Best Practices
- [Code Standards and Security](code-standards-and-security): Guidelines for maintaining code quality and security.
- [Monitoring and Logging Practices](monitoring-and-logging-practices): Recommended techniques for monitoring and logging in the project.

## 11. Legal and Licensing
- [Licensing](licensing): Information about the rights and restrictions associated with the use of the software.
- [Terms of Use](terms-of-use): Information about the terms and conditions for using the software.

## 12. Projections and Innovations
- [Future Plans](./../blob/master/FUTURE.md): Discussion on functionalities and improvements considered for future versions of the project.
- [Improvement Proposals](improvement-proposals): Space for the community to suggest and debate improvements and innovations.

## 13. Attachments and Useful Links
- [External Links and References](external-links-and-references): Additional resources and external documentation relevant to the project.

### 14. Security
- [Security Policy](./../blob/SECURITY.md): Details on the supported versions, reporting vulnerabilities, and general security practices.
