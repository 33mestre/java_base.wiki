# Overview

## Introduction

The Currency Conversion API is a Java-based REST API designed for currency conversion. This project serves as a foundational Java project that will be maintained on GitHub for educational and reference purposes. It demonstrates key concepts of API development, integration with external services, and data persistence using an embedded database, all within a Dockerized environment.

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
