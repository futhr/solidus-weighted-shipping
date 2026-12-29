# Security policy

## Supported versions

Security fixes are made on `main` for the Ruby and Solidus versions in the
[supported matrix](docs/testing.md#supported-matrix). Historical releases and
the archived Spree branches are not maintained.

## Report a vulnerability

Please do not open a public issue for an exploitable vulnerability. Use GitHub
private vulnerability reporting for this repository. If that is unavailable,
contact the maintainers at an address published in the gemspec.

Include the affected version or commit, Solidus and Ruby versions, reproduction
steps, likely impact, and any proposed mitigation. Never include real customer
data, credentials, or secrets.

## Dependency auditing

CI and the weekly security workflow update the Ruby advisory database and
report vulnerable dependencies as warnings. An advisory in a third-party gem
does not fail CI. The release workflow still stops on one. Dependency updates
are reviewed manually; this repository has no Dependabot configuration.

The browser tests use Puma 8.1.2 or later in the 8.x series. Puma is a development
and test dependency. Applications audit their own production bundles.
