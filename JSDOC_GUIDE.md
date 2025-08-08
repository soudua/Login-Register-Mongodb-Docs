# 📝 JSDoc Documentation Guide

This guide explains how to add JSDoc comments to your code for automatic documentation generation.

## 🏷️ Basic JSDoc Tags

### Function Documentation
```javascript
/**
 * Brief description of the function
 * @async - If function is asynchronous
 * @function functionName - Name of the function
 * @description Detailed description of what the function does
 * @param {type} paramName - Description of parameter
 * @param {Object} objectParam - Object parameter
 * @param {string} objectParam.property - Object property
 * @returns {Promise<type>} Description of return value
 * @throws {Error} Description of when errors are thrown
 * @example
 * // Usage example
 * const result = await functionName('param1', { property: 'value' });
 */
async function functionName(param1, objectParam) {
  // Function implementation
}
```

### Class Documentation
```javascript
/**
 * @class ClassName
 * @description Description of the class
 * @param {type} constructorParam - Constructor parameter description
 */
class ClassName {
  /**
   * @constructor
   * @param {type} param - Parameter description
   */
  constructor(param) {
    this.property = param;
  }

  /**
   * Method description
   * @method methodName
   * @param {type} param - Parameter description
   * @returns {type} Return value description
   */
  methodName(param) {
    return param;
  }
}
```

### Variable Documentation
```javascript
/**
 * Description of the variable
 * @type {type}
 * @constant
 * @default defaultValue
 */
const CONSTANT_NAME = 'value';

/**
 * Configuration object
 * @typedef {Object} Config
 * @property {string} apiKey - API key for external service
 * @property {number} timeout - Request timeout in milliseconds
 * @property {boolean} debug - Enable debug mode
 */
```

### API Endpoint Documentation
```javascript
/**
 * POST /api/endpoint - Brief description
 * @name EndpointName
 * @route {POST} /api/endpoint
 * @description Detailed description of the endpoint
 * @param {Object} req.body - Request body
 * @param {string} req.body.property - Property description
 * @returns {Object} 200 - Success response
 * @returns {Object} 400 - Error response
 * @example
 * // Request body:
 * {
 *   "property": "value"
 * }
 * // Success response:
 * {
 *   "success": true,
 *   "data": {}
 * }
 */
```

## 🎯 Best Practices

1. **Always document public functions and classes**
2. **Include parameter and return type information**
3. **Provide usage examples for complex functions**
4. **Document error conditions with @throws**
5. **Use @deprecated for outdated code**
6. **Group related functions with @namespace**

## 🔧 Advanced Tags

### File-level Documentation
```javascript
/**
 * @fileoverview Brief description of the file
 * @description Detailed description of file purpose
 * @author Your Name
 * @version 1.0.0
 * @since 1.0.0
 * @requires module:express
 * @requires module:mongoose
 */
```

### Type Definitions
```javascript
/**
 * @typedef {Object} User
 * @property {string} id - Unique user identifier
 * @property {string} username - User's username
 * @property {string} email - User's email address
 * @property {Date} createdAt - Account creation date
 */

/**
 * @typedef {Object} ApiResponse
 * @property {boolean} success - Request success status
 * @property {string} [message] - Optional response message
 * @property {*} [data] - Optional response data
 * @property {string} [error] - Optional error message
 */
```

### Linking and References
```javascript
/**
 * Processes user data using {@link validateUser} function
 * @see {@link https://docs.example.com} for more information
 * @param {User} user - User object (see {@link User} typedef)
 * @returns {Promise<ApiResponse>} Response object
 */
```

## 🚀 Generating Documentation

After adding JSDoc comments to your code:

```bash
# Generate documentation
npm run docs:generate

# Serve documentation locally
npm run docs:serve
```

## 📖 JSDoc Configuration

The project uses a custom JSDoc configuration (`jsdoc.conf.json`):

```json
{
  "source": {
    "include": ["./", "./mongodb/"],
    "includePattern": "\\.(js|jsx)$",
    "exclude": ["node_modules/", "coverage/", "tests/"]
  },
  "opts": {
    "destination": "./docs/"
  },
  "plugins": ["plugins/markdown"]
}
```

## 🎨 React Component Documentation

For React components, you can use JSDoc as well:

```jsx
/**
 * @component LoginForm
 * @description Form component for user authentication
 * @param {Object} props - Component props
 * @param {Function} props.onLogin - Callback function when login is successful
 * @param {Function} props.onSwitchToRegister - Callback to switch to register mode
 * @param {string} [props.message] - Optional message to display
 * @returns {JSX.Element} Rendered login form
 * @example
 * <LoginForm 
 *   onLogin={handleLogin}
 *   onSwitchToRegister={handleSwitch}
 *   message="Welcome back!"
 * />
 */
function LoginForm({ onLogin, onSwitchToRegister, message }) {
  // Component implementation
}
```

This guide will help you maintain comprehensive documentation as your project grows!
