# Short answers

**1. The job of each layer**
The route (`users.routes.js`) matches a URL and HTTP method, runs validation, and calls a controller method. The controller (`UsersController`) reads data from `req`, calls the service, and sends the status code and JSON response. The service (`UsersService`) holds the business rules, such as unique emails, hashing the password and never returning the hash. The repository (`UsersRepository`) only stores and finds data in an in-memory `Map`.

**2. Why arrow-function class fields?**
The router receives `controller.list` as a plain function, so Express calls it without the controller object in front of it. A normal method would then have `this` as `undefined`, and `this.usersService` would throw a `TypeError`. An arrow function takes `this` from the instance where it was created, so it stays bound.

**3. Why is the code hard to test?**
The controller calls `new UsersService(new UsersRepository())` inside its constructor, so a test cannot easily pass in a fake service or repository. Testing the controller therefore also runs the real service, real password hashing and real storage. This makes tests slower, harder to isolate and harder to force into error cases. Dependency injection fixes this by passing the service into the constructor.
