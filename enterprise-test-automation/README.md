# Enterprise Test Automation

## Overview
This project is designed for testing an enterprise site using various tools and technologies including Git, Jenkins, and AWS. It aims to provide a robust framework for automated testing of web applications.

## Project Structure
```
enterprise-test-automation
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── example
│   │   │           └── tests
│   │   │               └── AppTest.java
│   │   └── resources
│   │       └── test-data
│   │           └── config.yml
│   ├── test
│   │   └── java
│   │       └── com
│   │           └── example
│   │               └── tests
│   │                   └── SiteTests.java
├── infra
│   ├── Jenkinsfile
│   └── aws
│       └── terraform
│           └── main.tf
├── pom.xml
├── .gitignore
└── README.md
```

## Setup Instructions
1. **Clone the Repository**
   ```
   git clone <repository-url>
   cd enterprise-test-automation
   ```

2. **Build the Project**
   Ensure you have Maven installed, then run:
   ```
   mvn clean install
   ```

3. **Configure AWS Infrastructure**
   Navigate to the `infra/aws/terraform` directory and initialize Terraform:
   ```
   cd infra/aws/terraform
   terraform init
   terraform apply
   ```

4. **Run Tests**
   You can run the tests using Maven:
   ```
   mvn test
   ```

## Testing Framework
This project utilizes JUnit/TestNG for unit testing. The `AppTest.java` file contains the main application tests, while `SiteTests.java` focuses on specific features of the enterprise site.

## Continuous Integration
The Jenkinsfile defines the CI/CD pipeline, automating the build, test, and deployment processes. Ensure Jenkins is configured to point to this repository for seamless integration.

## Configuration
The `config.yml` file in the `src/main/resources/test-data` directory holds necessary configuration parameters such as environment variables and API endpoints.

## Contribution
Feel free to contribute to this project by submitting issues or pull requests. Ensure that your code adheres to the project's coding standards and includes appropriate tests.

## License
This project is licensed under the MIT License - see the LICENSE file for details.