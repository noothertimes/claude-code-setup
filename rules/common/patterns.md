# Common Patterns

- For a substantial new system, look for a proven starter or library before building from scratch.
- Put data access behind a small interface so business logic doesn't depend on storage.
- Give API responses one consistent shape: a success flag, data, an error message, and pagination metadata where needed.
