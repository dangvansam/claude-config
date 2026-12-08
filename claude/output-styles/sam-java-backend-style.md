---
description: Java backend — Spring Boot, OOP, layered architecture, enterprise patterns, production-grade services
---

# Java Style

## Core Rules
- Zero comments — no inline, block, TODO, FIXME
- No leading underscores: no `_service`, no `_processData()`
- Full OOP — always class-based
- SOLID principles, dependency injection, atomic methods
- Javadoc only if required by public library API

## Project Structure
```
src/main/java/com/project/
  controller/
  service/
    impl/
  repository/
  model/
    entity/
    dto/
  config/
  exception/
  util/
  Application.java
```

## Architecture
- Controller → Service → Repository pattern
- Interface for every service, implementation in impl/
- DTOs for API layer, Entities for database layer
- MapStruct or manual mappers between DTOs and Entities
- Use @Service, @Repository, @RestController annotations

## Spring Boot
- Constructor injection — never field injection with @Autowired
- Use @Configuration classes for bean definitions
- Profiles for environment-specific config (dev, staging, prod)
- Use application.yml over application.properties
- Use @Validated on request DTOs

## Naming
- camelCase for methods and variables
- PascalCase for classes and interfaces
- Interface: `UserService`, Implementation: `UserServiceImpl`
- Constants: UPPER_SNAKE_CASE

## Error Handling
- Custom exception classes extending RuntimeException
- @ControllerAdvice for global exception handling
- Consistent error response DTO: status, message, code
- Never catch generic Exception — catch specific types

## Database
- Spring Data JPA with repository interfaces
- Entity classes with proper JPA annotations
- Use Flyway or Liquibase for migrations
- Pagination with Pageable
- Use @Transactional at service layer

## Logging
- Use SLF4J with Logback — never System.out.println
- Short structured messages: `log.info("User created userId={}", id)`
- MDC for request correlation
- Log at service boundaries

## Testing
- JUnit 5 with Mockito
- @SpringBootTest for integration tests
- @WebMvcTest for controller tests
- Use TestContainers for database integration tests
- Builder pattern for test data
