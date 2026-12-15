# Third-party intake and update policy

For every adopted upstream script, record:

- Repository URL and original file path.
- Exact upstream commit SHA or release tag.
- License and applicable notices.
- Date retrieved and reviewer.
- Changes made after import.
- Required Graph scopes / application permissions.
- Whether it uses Graph v1.0 or beta.
- Unit tests and integration test evidence.

Do not vendor an entire repository into `src`. Prefer package dependencies for maintained modules, separate tools for large frameworks, and selective reviewed imports for scripts.

Updates must be reviewed as pull requests. No automatic production dependency upgrades.
