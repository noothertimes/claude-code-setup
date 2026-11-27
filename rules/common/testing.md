# Testing

- Target 80% coverage. Cover utilities, API and database integration, and critical user flows end to end.
- For new features and bug fixes, write the failing test first, make it pass with minimal code, then refactor.
- Fix the implementation rather than the test, unless the test is wrong. Check test isolation and mocks when failures look odd.
- Use Arrange-Act-Assert and names that describe behaviour, such as `returns empty array when no markets match query`.
