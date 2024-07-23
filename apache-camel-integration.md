### Apache Camel Integration

#### Introduction

Apache Camel is a powerful integration framework that offers a wide variety of components to connect heterogeneous systems. It allows the creation of integration routes declaratively using various DSLs (Domain Specific Languages) such as Java, XML, Groovy, Kotlin, among others.

#### Objectives

- **Facilitate integration** of different systems and communication protocols.
- **Automate complex workflows** and business processes.
- **Increase productivity** with a simple and declarative syntax.
- **Ensure robustness** and maintainability of integrations with a well-defined and modular architecture.

#### Prerequisites

- Java project with Spring Boot configured.
- Maven configured as the build tool.
- Familiarity with basic integration concepts and web services.

#### Step-by-Step Guide

##### 1. Add Apache Camel Dependencies

First, you need to add Apache Camel dependencies to your `pom.xml` file.

```xml
<dependency>
    <groupId>org.apache.camel.springboot</groupId>
    <artifactId>camel-spring-boot-starter</artifactId>
    <version>3.18.2</version> <!-- Use the latest stable version -->
</dependency>
<dependency>
    <groupId>org.apache.camel.springboot</groupId>
    <artifactId>camel-servlet-starter</artifactId>
    <version>3.18.2</version> <!-- Use the latest stable version -->
</dependency>
```
   
##### 2. Create Camel Route Class

Create a class to define your Camel routes.

```java
package com.sognisport.infrastructure.route;

import java.util.Map;
import org.apache.camel.builder.RouteBuilder;
import org.springframework.stereotype.Component;

@Component
public class CurrencyConversionRoute extends RouteBuilder {

    @Override
    public void configure() throws Exception {
        from("direct:fetchRate")
            .toD("https://api.exchangerate-api.com/v4/latest/${header.sourceCurrency}")
            .convertBodyTo(String.class)
            .unmarshal().json()
            .process(exchange -> {
                Map<String, Object> response = exchange.getIn().getBody(Map.class);
                Map<String, Double> rates = (Map<String, Double>) response.get("rates");
                exchange.getIn().setBody(rates);
            });
    }
}
```

##### 3. Create Camel Processor Class

Create a class to process the exchange rates.

```java
package com.sognisport.infrastructure.processor;

import org.apache.camel.Exchange;
import org.apache.camel.Processor;
import org.springframework.stereotype.Component;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

@Component
public class CurrencyConversionProcessor implements Processor {

    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    public void process(Exchange exchange) throws Exception {
        String response = exchange.getIn().getBody(String.class);
        JsonNode jsonNode = objectMapper.readTree(response);
        exchange.getIn().setBody(jsonNode);
    }
}
```

##### 4. Adjust Service to Use Camel

Adjust the `CurrencyConversionService` to use `ProducerTemplate` from Camel.

```java
package com.shelson.application.service;

import java.time.LocalDateTime;
import java.util.Map;
import org.apache.camel.ProducerTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shelson.application.dto.CurrencyConversionDTO;
import com.shelson.domain.model.Currency;
import com.shelson.domain.model.CurrencyConversion;
import com.shelson.domain.repository.CurrencyConversionRepository;
import com.shelson.infrastructure.exception.BusinessException;
import com.shelson.infrastructure.exception.ResourceNotFoundException;

@Service
public class CurrencyConversionService {

    @Autowired
    private CurrencyConversionRepository repository;
    
    @Autowired
    private ProducerTemplate producerTemplate;

    public CurrencyConversionDTO convertCurrency(Currency sourceCurrency, Currency targetCurrency, double amount) throws BusinessException {
        if (sourceCurrency == null || targetCurrency == null) {
            throw new BusinessException("Source and target currencies must not be null");
        }

        if (amount <= 0) {
            throw new BusinessException("Amount must be greater than zero");
        }

        Map<String, Double> rates;
        try {
            rates = producerTemplate.requestBodyAndHeader("direct:fetchRate", null, "sourceCurrency", sourceCurrency.getCode(), Map.class);
        } catch (Exception ex) {
            throw new ResourceNotFoundException("Error fetching exchange rates from API: " + ex.getMessage());
        }

        Double rate = rates.get(targetCurrency.getCode());

        if (rate == null) {
            throw new ResourceNotFoundException("Invalid target currency");
        }

        double convertedAmount = amount * rate;
        CurrencyConversion conversion = new CurrencyConversion(sourceCurrency, targetCurrency, rate, LocalDateTime.now());
        repository.save(conversion);

        return new CurrencyConversionDTO(sourceCurrency, targetCurrency, rate, LocalDateTime.now(), amount, convertedAmount);
    }
}
```

##### 5. Adjust Controller to Use Camel

Adjust the `CurrencyConversionController` to use `ProducerTemplate` from Camel and fix the method signature of `requestBodyAndHeaders`.

   ```java
   package com.shelson.application.controller;

   import org.apache.camel.ProducerTemplate;
   import org.springframework.beans.factory.annotation.Autowired;
   import org.springframework.web.bind.annotation.GetMapping;
   import org.springframework.web.bind.annotation.RequestMapping;
   import org.springframework.web.bind.annotation.RequestParam;
   import org.springframework.web.bind.annotation.RestController;
   import com.shelson.application.dto.CurrencyConversionDTO;
   import com.shelson.domain.model.Currency;
   import io.swagger.annotations.Api;
   import io.swagger.annotations.ApiOperation;
   import io.swagger.annotations.ApiParam;
   import io.swagger.annotations.ApiResponse;
   import io.swagger.annotations.ApiResponses;
   import java.util.HashMap;
   import java.util.Map;

   @RestController
   @RequestMapping("/api/v1/conversions")
   @Api(value = "Currency Conversion Controller", description = "Currency conversion operations")
   public class CurrencyConversionController {

       @Autowired
       private ProducerTemplate producerTemplate;

       @GetMapping("/convert")
       @ApiOperation(value = "Converts the source currency to the target currency", notes = "Returns the currency conversion details")
       @ApiResponses(value = {
               @ApiResponse(code = 200, message = "Successful operation", response = CurrencyConversionDTO.class),
               @ApiResponse(code = 400, message = "Invalid input")
       })
       public CurrencyConversionDTO convertCurrency(
               @RequestParam @ApiParam(value = "Source currency", example = "USD") Currency source, 
               @RequestParam @ApiParam(value = "Target currency", example = "BRL") Currency target,
               @RequestParam @ApiParam(value = "Amount to be converted", example = "100.0") double amount) {

           Map<String, Object> headers = new HashMap<>();
           headers.put("sourceCurrency", source);
           headers.put("targetCurrency", target);

           return producerTemplate.requestBodyAndHeaders("direct:convertCurrency", amount, headers, CurrencyConversionDTO.class);
       }
   }
   ```

## Why Use Apache Camel?

Apache Camel is used to simplify the integration of different systems and protocols by providing a uniform interface and various pre-built components. Camel's main advantages include:

1. **Ease of Integration**: Camel provides a standardized way to connect different systems, reducing the complexity of custom integration code.
2. **Component Reusability**: Camel offers a wide range of components to handle various protocols and data formats, allowing developers to reuse these components without writing custom implementations.
3. **Declarative Route Definitions**: With Camel, you can define integration routes declaratively, making the integration logic more readable and maintainable.
4. **Scalability and Flexibility**: Camel routes can be easily scaled and modified to accommodate changes in the integration requirements.
5. **Error Handling**: Camel provides robust error handling mechanisms that help in managing integration errors gracefully.
6. **Monitoring and Management**: Camel routes can be monitored and managed using tools like Hawtio, providing better visibility into the integration flows.

### Detailed Explanation of Camel Usage

In the provided code, Apache Camel is primarily used for routing messages between different components and services. The key parts of the integration are:

#### Route Definition
This is where the integration logic is defined. The route specifies the source and target of the messages and any processing that needs to be done in between.

   ```java
   package com.sognisport.infrastructure.route;

   import java.util.Map;
   import org.apache.camel.builder.RouteBuilder;
   import org.springframework.stereotype.Component;

   @Component
   public class CurrencyConversionRoute extends RouteBuilder {

       @Override
       public void configure() throws Exception {
           from("direct:fetchRate")
               .toD("https://api.exchangerate-api.com/v4/latest/${header.sourceCurrency}")
               .convertBodyTo(String.class)
               .unmarshal().json()
               .process(exchange -> {
                   Map<String, Object> response = exchange.getIn().getBody(Map.class);
                   Map<String, Double> rates = (Map<String, Double>) response.get("rates");
                   exchange.getIn().setBody(rates);
               });
       }
   }
   ```

- **from("direct:fetchRate")**: This defines the starting point of the route, where the messages are received.
- **toD("https://api.exchangerate-api.com/v4/latest/${header.sourceCurrency}")**: This sends a dynamic HTTP request to an external API to fetch exchange rates, with the source currency being passed as a header.
- **convertBodyTo(String.class)**: Converts the response body to a string.
- **unmarshal().json()**: Converts the response from JSON format to a Java Map.
- **process(exchange -> {...})**: A custom processor to extract and set the rates from the response.

#### Service Method Using ProducerTemplate
The `ProducerTemplate` is used to send messages to the Camel routes. This allows you to decouple the service logic from the route definitions.

   ```java
   public CurrencyConversionDTO convertCurrency(Currency sourceCurrency, Currency targetCurrency, double amount) throws BusinessException {
       if (sourceCurrency == null || targetCurrency == null) {
           throw new BusinessException("Source and target currencies must not be null");
       }

       if (amount <= 0) {
           throw new BusinessException("Amount must be greater than zero");
       }

       Map<String, Double> rates;
       try {
           rates = producerTemplate.requestBodyAndHeader("direct:fetchRate", null, "sourceCurrency", sourceCurrency.getCode(), Map.class);
       } catch (Exception ex) {
           throw new ResourceNotFoundException("Error fetching exchange rates from API: " + ex.getMessage());
       }

       Double rate = rates.get(targetCurrency.getCode());

       if (rate == null) {
           throw new ResourceNotFoundException("Invalid target currency");
       }

       double convertedAmount = amount * rate;
       CurrencyConversion conversion = new CurrencyConversion(sourceCurrency, targetCurrency, rate, LocalDateTime.now());
       repository.save(conversion);

       return new CurrencyConversionDTO(sourceCurrency, targetCurrency, rate, LocalDateTime.now(), amount, convertedAmount);
   }
   ```

- **producerTemplate.requestBodyAndHeader("direct:fetchRate", null, "sourceCurrency", sourceCurrency.getCode(), Map.class)**:
   - This sends a message to the `direct:fetchRate` route with the `sourceCurrency` header.
   - **requestBodyAndHeader**: Sends a request message and waits for a response. The method parameters include the endpoint URI, the message body (which is `null` in this case), the header name (`sourceCurrency`), the header value (`sourceCurrency.getCode()`), and the expected response type (`Map.class`).

#### Controller Method Using ProducerTemplate
This method in the controller is responsible for handling HTTP requests and delegating the currency conversion logic to the service.

   ```java
   @GetMapping("/convert")
   @ApiOperation(value = "Converts the source currency to the target currency", notes = "Returns the currency conversion details")
   @ApiResponses(value = {
           @ApiResponse(code = 200, message = "Successful operation", response = CurrencyConversionDTO.class),
           @ApiResponse(code = 400, message = "Invalid input")
   })
   public CurrencyConversionDTO convertCurrency(
           @RequestParam @ApiParam(value = "Source currency", example = "USD") Currency source, 
           @RequestParam @ApiParam(value = "Target currency", example = "BRL") Currency target,
           @RequestParam @ApiParam(value = "Amount to be converted", example = "100.0") double amount) {

       Map<String, Object> headers = new HashMap<>();
       headers.put("sourceCurrency", source);
       headers.put("targetCurrency", target);

       return producerTemplate.requestBodyAndHeaders("direct:convertCurrency", amount, headers, CurrencyConversionDTO.class);
   }
  ```

- **producerTemplate.requestBodyAndHeaders("direct:convertCurrency", amount, headers, CurrencyConversionDTO.class)**:
   - This sends a message to the `direct:convertCurrency` route with the specified amount and headers.
   - **requestBodyAndHeaders**: Similar to `requestBodyAndHeader`, this method sends a request with a body and multiple headers. The parameters include the endpoint URI, the message body (`amount`), the headers (`headers`), and the expected response type (`CurrencyConversionDTO.class`).

By using Apache Camel, we achieve a more modular and maintainable integration approach. Camel's ability to handle various protocols and data formats out-of-the-box reduces the need for custom integration code, making the development process faster and more reliable.

---

# Wiki

## 1. Introduction to the Project
- [Overview](overview): Presentation of the project, highlighting its purpose and the context in which it is embedded.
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
- **Apache Camel Integration**.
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

