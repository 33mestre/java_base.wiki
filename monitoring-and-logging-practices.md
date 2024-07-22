# Monitoring and Logging Practices

## Logging Implementation

Logs are essential for monitoring and debugging the application. They provide valuable information about the application's behavior in real-time and help identify issues.

### Log Configuration in Spring Boot

In Spring Boot, logs can be configured in the `application.properties` file. Here are some common configurations:

```properties
logging.level.org.springframework.web=ERROR
logging.level.org.springframework.boot=ERROR
logging.level.root=INFO
logging.file.name=logs/java_base.log
logging.pattern.console=%d{yyyy-MM-dd HH:mm:ss} - %msg%n
logging.pattern.file=%d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n
```

### Utilização de Logs no Código

Para adicionar logs ao código, foi utilizado o framework SLF4J juntamente com a implementação do Logback, que é a implementação padrão do Spring Boot.

**Exemplo de utilização de logs em um serviço:**

```java
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

@Service
public class CurrencyConversionService {

    private static final Logger logger = LoggerFactory.getLogger(CurrencyConversionService.class);

    public void convertCurrency(Currency sourceCurrency, Currency targetCurrency, double amount) {
        logger.info("Iniciando a conversão de moeda de {} para {}", sourceCurrency, targetCurrency);

        // Lógica de conversão de moeda

        logger.info("Conversão concluída com sucesso");
    }
}
```

## Best Development Practices

Following best development practices is crucial to ensure code quality, maintainability, and scalability. Here are some recommended best practices:

### Clean and Readable Code

- **Descriptive variable and method names**: Use names that clearly describe the purpose of the variable or method.
- **Useful comments**: Add comments only where necessary to explain complex logic or design decisions.
- **Code organization**: Maintain a consistent code structure, breaking it down into smaller, cohesive methods and classes.

### SOLID Principles

- **Single Responsibility Principle (SRP):** A class should have only one responsibility.
- **Open/Closed Principle (OCP):** Classes should be open for extension but closed for modification.
- **Liskov Substitution Principle (LSP):** Subtypes must be substitutable for their base types.
- **Interface Segregation Principle (ISP):** Many specific interfaces are better than one general interface.
- **Dependency Inversion Principle (DIP):** Depend on abstractions, not on concrete implementations.

### Exception Handling

Custom exceptions: Create custom exceptions for specific situations, making error handling easier.
Clear error messages: Provide clear and informative error messages.

Example of a custom exception:

```java
public class ResourceNotFoundException extends RuntimeException {
    public ResourceNotFoundException(String message) {
        super(message);
    }
}
```

### Unit Tests

Test coverage: Ensure good test coverage for critical parts of the code.
Independent tests: Tests should be independent of each other and the environment.
Mocking: Use mocking frameworks like Mockito to test code units in isolation.

### Version Control

Frequent commits: Make frequent commits with descriptive messages.
Feature branches: Use separate branches for each new feature or bug fix.
Pull Requests: Use pull requests to review code before merging it into the main branch.

### Documentation

Document the code: Use JavaDoc to document classes and methods.
Project documentation: Keep an updated README.md with project setup and execution instructions.

## Conclusion

By following these logging and development practices, you can ensure that your code is easier to maintain, debug, and scale. Implementing logs and adhering to good development practices are essential for the long-term success of any software project.
