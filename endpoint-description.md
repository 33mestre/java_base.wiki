# Endpoint Description

The Currency Conversion API provides endpoints for converting currency values. Below is a detailed description of the available endpoints, including methods, parameters, and usage examples.

## Convert Currency Endpoint

### Endpoint
`GET /api/v1/conversions/convert`

### Description
Converts the source currency to the target currency.

### Parameters

- **source** (required): The source currency code (e.g., "USD").
- **target** (required): The target currency code (e.g., "BRL").
- **amount** (required): The amount to be converted.

### Example Request

```bash
curl -X GET "http://localhost:8080/api/v1/conversions/convert?source=USD&target=BRL&amount=100" -H "Accept: application/json"
```

### Example Response

```json
{
  "sourceCurrency": "USD",
  "targetCurrency": "BRL",
  "conversionRate": 5.25,
  "queryDate": "2024-07-12T18:12:24",
  "amount": 100.0,
  "convertedAmount": 525.0
}
```

### Response Codes

- **200 OK**: Successful operation.
- **400 Bad Request**: Invalid input parameters.

## Swagger Documentation

The API is documented using Swagger. You can access the interactive API documentation at [http://localhost:8080/swagger-ui/](http://localhost:8080/swagger-ui/).

### Swagger Configuration in `pom.xml`

```xml
<dependency>
    <groupId>io.swagger</groupId>
    <artifactId>swagger-annotations</artifactId>
    <version>1.5.21</version>
</dependency>
<dependency>
    <groupId>io.swagger</groupId>
    <artifactId>swagger-models</artifactId>
    <version>1.5.21</version>
</dependency>

<plugin>
    <groupId>com.github.kongchen</groupId>
    <artifactId>swagger-maven-plugin</artifactId>
    <version>3.1.8</version>
    <configuration>
        <apiSources>
            <apiSource>
                <springmvc>true</springmvc>
                <locations>com.shelson.application</locations>
                <schemes>http,https</schemes>
                <host>localhost:8080</host>
                <basePath>/api-doc</basePath>
                <info>
                    <title>Currency Conversion API</title>
                    <version>v1</version>
                    <description>API for converting currency rates</description>
                    <contact>
                        <email>shelson@gmail.com</email>
                        <name>Shelson Ferrari</name>
                        <url>https://about.me/shelson</url>
                    </contact>
                    <license>
                        <url>https://github.com/33mestre/java_base/blob/master/LICENSES</url>
                        <name>Dual Licence - MIT License and Apache License 2.0</name>
                    </license>
                </info>
                <outputFormats>json,yaml</outputFormats>
                <outputPath>sys/swagger</outputPath>
                <swaggerDirectory>sys</swaggerDirectory>
                <securityDefinitions>
                    <securityDefinition>
                        <name>basicAuth</name>
                        <type>basic</type>
                    </securityDefinition>
                </securityDefinitions>
            </apiSource>
        </apiSources>
    </configuration>
</plugin>
```