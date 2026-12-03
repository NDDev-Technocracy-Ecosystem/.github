set shell := ["bash", "-euo", "pipefail", "-c"]

# Lists the commands.
default:
    @just --list

# Checks Markdown, recipe formatting and source secrets without network access.
check:
    just --fmt --check
    rumdl check --no-cache README.md AGENTS.md profile/README.md
    betterleaks dir --redact=100 --no-banner --log-level error .

# Runs the full validation.
verify: check
