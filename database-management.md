# Database Management

The project uses the H2 database for development and testing purposes. Below are strategies and practices for efficient management of the database.

## H2 Configuration

The H2 database is an embedded in-memory database that is easy to configure and use. It allows for quick testing and development without needing an external database server.

### Settings in application.properties

```properties
# H2 Console
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console
spring.h2.console.settings.web-allow-others=true

# Datasource
spring.datasource.url=jdbc:h2:mem:java_base;DB_CLOSE_DELAY=-1;DB_CLOSE_ON_EXIT=FALSE
spring.datasource.driverClassName=org.h2.Driver
spring.datasource.username=sa
spring.datasource.password=
```

## Accessing the H2 Console

The H2 console is a web interface that allows you to execute queries and manage the in-memory database.

### Accessing the Console via Web

Start the application.

Open the browser and go to [http://localhost:8080/h2-console](http://localhost:8080/h2-console).

### Connection Settings

Use the following settings to connect to the H2 database:

- **JDBC URL:** jdbc:h2:mem:java_base
- **User Name:** sa
- **Password:** (leave blank)

## Executing Queries in H2

After connecting to the H2 console, you can execute SQL queries to view and manipulate the data.

### Query Example

```sql
SELECT * FROM CURRENCY_CONVERSIONS;
```

## Data Persistence

The in-memory H2 database is volatile, and all data will be lost upon restarting the application. To persist data, you need to configure a persistent database, such as PostgreSQL or MySQL.

### Configuring a Persistent Database

To configure a persistent database, you should change the datasource properties in `application.properties` to point to the desired database. For example, to use PostgreSQL:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/java_base
spring.datasource.driverClassName=org.postgresql.Driver
spring.datasource.username=your-username
spring.datasource.password=your-password
spring.jpa.hibernate.ddl-auto=update
```

## Ways to Access the H2 Database

### Access via Command Terminal

Using CURL

```bash
curl -s -X GET "http://localhost:8080/api/v1/conversions/convert?source=BRL&target=EUR&amount=33" -H "Accept: application/json" | jq
```

### Access via Postman

Import the file `postman_collection.json` in Postman to use the application.

### Java Swing

```bash
mvn clean compile
mvn exec:java -Dexec.mainClass="com.sognisport.swing.CurrencyConverterSwingApp"
```

## Final Considerations

The H2 database is an excellent tool for development and testing due to its simplicity and ease of configuration. However, for production environments, it is recommended to use a more robust and persistent relational database, such as PostgreSQL or MySQL.

## Benefits of Using H2

- Easy configuration and use
- Ideal for quick development and testing
- No need for additional software installation

## Limitations of Using H2

- Data does not persist between restarts
- Not recommended for production environments

## Conclusion

The H2 database is a powerful tool for development, providing a quick and efficient way to test the application and manage temporary data. By following these instructions, you can configure, access, and use H2 effectively in your project.
