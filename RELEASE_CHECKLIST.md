# Release Checklist

Complete this checklist before any public GitHub release.

- [ ] Synthetic examples only.
- [ ] No private, client, employer, recruiter, school, family, or personal data.
- [ ] No Unit27 internal operating material beyond public-facing repo context.
- [ ] README uses bounded claims.
- [ ] App copy states that Release Desk is not a verifier, fact-checker, fraud detector, certification system, compliance tool, legal tool, medical tool, or truth oracle.
- [ ] MIT license is present.
- [ ] CI workflow is present.
- [ ] `bin/rails test` passes.
- [ ] `bin/rubocop` passes.
- [ ] `bin/brakeman --no-pager` passes.
- [ ] `bin/bundler-audit` passes or any network/database limitation is documented.
- [ ] Seed data reviewed for synthetic-only content.
- [ ] Explicit release approval recorded before remote creation, push, deploy, or public post.
