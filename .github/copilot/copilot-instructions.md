# Copilot Instructions

## Project Overview
This is a Robot Framework test automation project focused on web application testing. The framework follows the Page Object Model (POM) pattern and uses the Browser library for web interactions.

## Key Components

### Test Structure
- Tests are organized by functionality in the `Tests/` directory
- Each test suite follows Robot Framework's syntax and best practices
- Test cases include both positive and negative scenarios

### Resource Files
- Keywords: Reusable test steps and functions
- Locators: Element identifiers using stable selectors
- Variables: Test data and configuration

## Common Tasks

### Adding New Test Cases
1. Identify appropriate test suite or create new one
2. Follow existing pattern:
   ```robotframework
   *** Test Cases ***
   New Test Case Name
       [Documentation]    Clear description of the test
       [Tags]    relevant    tags    here
       Given precondition keyword
       When action keyword
       Then verification keyword
   ```

### Modifying Test Data
1. Locate appropriate variable file
2. Update values maintaining existing format
3. Consider impact on existing tests

### Adding Keywords
1. Choose appropriate keyword file
2. Follow naming convention: Clear_And_Descriptive_Name
3. Include documentation
4. Use proper argument names

### Working with Locators
1. Prefer stable selectors (id > data-testid > css)
2. Document any dynamic elements
3. Group related locators together

## Project-Specific Guidelines

### URL Handling
- Base URL: https://practicetestautomation.com/practice-test-login/
- Environment-specific configurations in variables

### Test Data
- Test credentials in `login_variables.robot`
- Invalid test data patterns defined for negative testing

### Error Messages
- Exact error message text used in assertions
- Messages defined as variables for maintenance

## Best Practices

### Code Organization
1. Keep test cases atomic
2. Reuse keywords when possible
3. Maintain clear documentation
4. Use appropriate tags

### Maintenance
1. Regular locator validation
2. Update error messages when application changes
3. Verify test independence
4. Keep documentation current

## Quick References

### Common Variables
```robotframework
${BROWSER}          chromium
${TIMEOUT}          10s
${VALID_USERNAME}   student
${VALID_PASSWORD}   Password123
```

### Essential Keywords
```robotframework
Login With Valid Credentials
    Input Username    ${VALID_USERNAME}
    Input Password    ${VALID_PASSWORD}
    Click Login Button
    Login Should Be Successful
```

### Important Locators
```robotframework
${USERNAME_FIELD}    id=username
${PASSWORD_FIELD}    id=password
${LOGIN_BUTTON}      id=submit
${ERROR_MESSAGE}     id=error
```