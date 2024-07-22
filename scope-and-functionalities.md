# Scope and Functionalities

## Scope

The Currency Conversion API project serves as a foundational Java application, providing a comprehensive example of RESTful API development, integration with external services, and containerization using Docker. The project is designed to be easily extensible, maintainable, and deployable across various environments, including Windows, Linux, and Unix.

## Main Functionalities

### 1. Currency Conversion
- **API Input**: Accepts currency pairs (e.g., USD to BRL) and the amount to be converted.
- **External Service Integration**: Uses the Exchange Rate API to fetch real-time conversion rates.
- **Data Persistence**: Stores query information, including date, time, conversion rate, and input currencies, in an embedded H2 database.
- **API Response**: Returns the conversion rate obtained from the external service.

### 2. Dockerized Environment
- **Containerization**: The entire application, including the API and database, is containerized using Docker.
- **Cross-Platform Support**: Provides shell scripts (`.sh`) and batch scripts (`.bat`) to facilitate execution on different operating systems.

### 3. Continuous Integration and Continuous Delivery (CI/CD)
- **Automated Pipelines**: Uses GitHub Actions to automate testing, building, and deployment processes.
- **Documentation Generation**: Automatically generates and updates documentation files, such as `CHANGELOG.md`, `.env`, `swagger.json`, `swagger.yaml`, and `DIRECTORY.md`.
- **Testing and Validation**: Runs unit tests, integration tests, and E2E tests to ensure code quality.

### 4. Multi-Application Support
- **Console Terminal**: Provides a console terminal (`index.sh` and `index.bat`) to access various Dockerized applications, including:
  - **Server**: Java Spring server.
  - **Console**: Currency conversion client.
  - **DB**: Data lister for persisted data.
  - **Directory**: Generates and views the `DIRECTORY.md` file.
  - **Changelog**: Generates and views the project changelog.

### 5. Internationalization
- **Configurable Language Support**: Supports internationalization by configuring the `project.properties` file.
- **Message Localization**: Allows messages and labels to be translated into different languages.

### 6. Project Documentation and Licensing
- **Detailed Documentation**: Includes comprehensive documentation on project architecture, development flow, API specifications, and more.
- **Licensing**: Dual-licensed under MIT and Apache 2.0 licenses.

### 7. Future Enhancements
- **FUTURE.md**: Maintains a file outlining planned enhancements and future developments.
- **Community Contributions**: Encourages community contributions and discussions on improvement proposals.

## Summary

The Currency Conversion API project offers a robust, scalable, and well-documented solution for currency conversion. With its modular architecture, automated CI/CD pipelines, and comprehensive testing, it serves as an exemplary base for Java developers aiming to build and maintain similar applications.

