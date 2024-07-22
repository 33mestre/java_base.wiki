# Installation Instructions

## Cloning the Project Repository

To clone the project repository, follow these steps:

1. Clone the GitHub repository and navigate to the project directory:
   
    ```bash
    git clone https://github.com/33mestre/java_base.git
    cd java_base
    ```

## Running with Docker

The project is designed to run seamlessly with Docker. The provided scripts handle the installation and execution of Docker containers.

If Docker is not installed, the scripts will handle the installation process.

### Running the Project with Docker

To run the project using Docker, execute the `index.bat` script for Windows or the `index.sh` script for Linux and Mac. These scripts will open a console terminal with the following main menu:

Console Terminal 
Main Menu
---------------------------------
EOF

echo "Selecione uma opção:"
echo "[1] - Server"
echo "[2] - Console"
echo "[3] - DB"
echo "[4] - Directory"
echo "[5] - Changelog"

Each option in the menu calls the corresponding script that manages the specific Docker container:

- **Server**: Java Spring Server on port 80 and H2 DB Server on port 8092.
- **Console**: Docker environment to run a Java console application, allowing testing of the Currency Conversion API application.
- **DB**: DB Tester Installation and Execution Script (SELECT CURRENCY_CONVERSIONS from H2 DB).
- **Directory**: Script to generate the DIRECTORY.md file.
- **Changelog**: Script that:
  - Obtains the list of Git commits in the format: hash, date, author, and message.
  - Defines and increments the project version according to the commits.
  - Updates the 'CHANGELOG.md' file with a detailed log of all changes.
  - Updates the '.env' file with the new project version.
  - Ignores commits containing the keyword "AUTO_COMMIT".

## Running without Docker

To run the project without Docker, ensure you have the following installed:

- Java 17 or higher
- Maven
- Python
- Groovy

### Steps to Run without Docker

1. **Clone the repository**:
   
    ```bash
    git clone https://github.com/33mestre/java_base.git
    cd java_base
    ```

2. **Install dependencies**:
   
    ```bash
    mvn clean install
    ```

3. **Run the application**:
   
    ```bash
    mvn spring-boot:run
    ```

You can use any Java IDE like Eclipse, IntelliJ IDEA, or VS Code to import the project using the `pom.xml` file.
