---
name: insecure-defaults
description: "Trail of Bits insecure defaults security audit. Audits a file, directory, or whole repo for insecure default configuration: fallback secrets, default credentials, fail-open switches, weak crypto, permissive access, and debug leakage, using a 5-step refuting verifier before reporting."
---

# Insecure Defaults Audit (Trail of Bits)

Audits a codebase for insecure default configuration and traces each candidate to its security decision before reporting it.

## Reference Corpus (`references/`)

Load the relevant reference files from `references/` (both `.json` seed patterns and `.md` discriminators) for each category:

| Category | Example | Reference Files |
| :--- | :--- | :--- |
| **Fallback secrets** | `SECRET = env.get('KEY') or 'dev'` | `references/fallback-secrets.md`, `references/fallback-secrets.json` |
| **Default credentials** | seeded `admin` / `admin123` | `references/default-credentials.md`, `references/default-credentials.json` |
| **Fail-open switches** | `getenv('REQUIRE_AUTH', 'false')` | `references/fail-open-security.md`, `references/fail-open-security.json` |
| **Weak crypto** | `hashlib.md5(password)` | `references/weak-crypto.md`, `references/weak-crypto.json` |
| **Permissive access** | `ACL='public-read'`, `0o666`, CORS `*` | `references/permissive-access.md`, `references/permissive-access.json` |
| **Debug leakage** | `traceback.format_exc()` in HTTP response | `references/debug-features.md`, `references/debug-features.json` |

## Audit Workflow

1. **Recon**: Identify target scope, tech stack, config wrappers (e.g., `get_setting(k, default)`), and deployment manifests.
2. **Discover**: Sweep the target across all 6 categories using the seed patterns in `references/*.json` plus stack-derived patterns. Deduplicate by `category:file:line`.
3. **5-Step Refuting Verifier**: Assume each candidate is refuted until it survives ALL checks:
   1. Is the file reachable in production?
   2. Is the insecure value the one that actually runs? (Configurable fallback vs. fail-secure crash; unconditional insecure defaults cannot be refuted by a missing env var.)
   3. Is the value actually insecure per `references/<category>.md` (**Report when** / **Skip when**)?
   4. Does it reach a security decision? Cite the exact file, line, and sink.
   5. For configurable fallbacks: does deployment always supply the variable? (None = CRITICAL, partial/undetermined = reachable, all manifests set it = lower severity.)
4. **Report**: Present only verified findings with severity, exact `file:line`, security sink, and concrete remediation.
