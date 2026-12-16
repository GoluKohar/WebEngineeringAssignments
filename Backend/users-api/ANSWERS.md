# Short answers

**1. Middleware pipeline**
If middleware neither calls `next()` nor sends a response, Express leaves the request unresolved and the client eventually gets a timeout. If `requireJson` were registered after `app.use('/api/v1/users', ...)`, its form-encoded POST would never reach it because the users route is already matched and may continue through the route pipeline. Depending on the route handler and body, the request would likely receive a confusing validation 400 instead of the intended 415. Middleware order is therefore important, and `requireJson` must run before the JSON parser and routes.

**2. Dependency Injection**
Dependency Injection means a class receives the dependencies it needs instead of constructing them internally. In `container.js`, `createContainer()` creates the `UsersRepository`, passes it into `UsersService`, passes that service into `UsersController`, and passes the controller to the router and app. Tests can override the repository, hasher, or complete service through `overrides`, while production simply calls `createContainer()` with no overrides.

**3. Tests that require Dependency Injection**
The controller unit test that injects a `vi.fn()` fake service could not be written with Assignment 2.1 because `UsersController` constructed a real `UsersService` and `UsersRepository` inside its own constructor. The integration test that replaces the entire service with a fake service could also not be written before DI because `createApp()` did not accept container objects and the routes always created their own real controller. DI also enables fast fake hashing and fresh repositories for each test.
