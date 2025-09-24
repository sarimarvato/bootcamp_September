# Test Automation Framework - Robot Framework

## Overview
This repository contains an automated testing framework built using Robot Framework for web application testing. The current implementation focuses on login functionality testing with both positive and negative test scenarios.

## Project Structure
```
├── Resources/
│   ├── Keywords/
│   │   └── login_keywords.robot    # Reusable test keywords
│   ├── Locators/
│   │   └── login_locators.robot    # Page element locators
│   └── Variables/
│       └── login_variables.robot    # Test configuration and data
├── Tests/
│   └── LoginTests/
│       └── login.robot             # Test cases
├── Results/                        # Test execution results
└── requirements.txt               # Python dependencies
```

## Prerequisites
- Python 3.x
- Virtual Environment
- Robot Framework
- Browser Library for Robot Framework

## Setup Instructions

1. Clone the repository
```bash
git clone [repository-url]
cd [repository-name]
```

2. Create and activate virtual environment
```bash
python -m venv venv
.\venv\Scripts\activate  # Windows
source venv/bin/activate # Linux/Mac
```

3. Install dependencies
```bash
pip install robotframework robotframework-browser
rfbrowser init
```

## Test Execution

### Run all tests
```bash
robot Tests/LoginTests/login.robot
```

### Run specific test tags
```bash
robot --include negative Tests/LoginTests/login.robot  # Run only negative tests
robot --include smoke Tests/LoginTests/login.robot     # Run only smoke tests
```

## Test Cases

### Positive Tests
- Valid Login: Successful login with correct credentials

### Negative Tests
- Invalid Username: Login attempt with incorrect username
- Invalid Password: Login attempt with incorrect password
- Empty Username: Login attempt with empty username field
- Empty Password: Login attempt with empty password field
- Empty Credentials: Login attempt with both fields empty
- Special Characters Username: Login attempt with special characters
- SQL Injection Attempt: Basic SQL injection prevention test

## Configuration

Test variables are configured in `Resources/Variables/login_variables.robot`:
- Browser: Chromium (default)
- Base URL: https://practicetestautomation.com/practice-test-login/
- Default timeout: 10 seconds

## For AI Agents (Copilot)

### Project Context
- **Framework**: Robot Framework
- **Testing Type**: Web UI Testing
- **Pattern**: Page Object Model (POM)
- **Main Libraries**: Browser Library

### File Purposes
- `login_keywords.robot`: Contains reusable keywords for login operations
- `login_locators.robot`: Stores element locators (IDs, CSS selectors)
- `login_variables.robot`: Manages test configuration and test data
- `login.robot`: Contains actual test cases and test suites

### Common Operations
1. Adding new test cases:
   - Add to appropriate test suite in `Tests/` directory
   - Follow existing pattern with [Documentation] and [Tags]
   
2. Adding new keywords:
   - Add to appropriate file in `Resources/Keywords/`
   - Include proper documentation

3. Modifying locators:
   - Update in `Resources/Locators/` directory
   - Use appropriate selector strategy (ID preferred)

4. Adding test data:
   - Add to `Resources/Variables/` directory
   - Document any special conditions or requirements

### Best Practices
- Keep test cases atomic and independent
- Use meaningful variable names
- Include proper documentation for keywords
- Tag test cases appropriately
- Follow Robot Framework's style guide

### Test Maintenance
When updating tests:
1. Verify locators are still valid
2. Ensure error messages match current application behavior
3. Update test data if application requirements change
4. Maintain test independence

## Contribution Guidelines
1. Create feature branch
2. Follow existing code structure
3. Add appropriate documentation
4. Create pull request with clear description

## License
[Specify License]