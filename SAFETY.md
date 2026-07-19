# Safety Checklist

Follow this checklist before executing any generated commands or deploying automation that runs on systems:

1. Environment
   - Run only in a dedicated staging sandbox or isolated VM.
   - Ensure backups/snapshots exist for any target resources.
2. Review
   - Manually review `Skill` prompt and the generated command list.
   - Confirm allowed command list and denylist (blacklist) before execution.
3. Dry-run
   - Use `--dry-run` flags or set a `DRY_RUN=true` environment variable when available.
   - Validate effects on test data only.
4. Least privilege
   - Run automation with the minimal permissions required.
   - Avoid running as root or administrator unless strictly necessary.
5. Audit and Logging
   - Enable detailed logging and centralized log collection (stdout/stderr, exit codes).
   - Keep immutable logs for post-execution review.
6. Rollback & Escalation
   - Prepare rollback steps and validate they work on staging.
   - Define escalation contacts and procedures for production incidents.
7. Approval
   - Require manual sign-off for any changes that modify persistent state in production.

Use this checklist as part of PR reviews and pre-deployment runbooks.
