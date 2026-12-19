# Security Policy

<p align="center">
<strong>English</strong> · <a href="security.es.md">Español</a> · <a href="security.pt-BR.md">Português (BR)</a>
</p>

## Supported Versions

The only supported version is the current `main` branch. Fixes are applied there and not backported.

## Reporting a Vulnerability

Please don't open a public issue. Report it privately [on GitHub](https://github.com/dariomatias-dev/momentum_app/security/advisories/new), with:

- what the problem is and what it allows;
- the steps to reproduce it;
- the commit you built from and the system you tested on.

This is a solo open source project, with no formal response time. Every report is read and answered.

## Data and Permissions

The app has no account and no server, and its release build doesn't ask for network access, which `test/security/android_permissions_test.dart` guards. Tasks and habits are kept in a local database, unencrypted, and settings in the preferences of the platform. The backup of the operating system may include them.

On Android it asks to send notifications and to schedule them again after a restart, and it uses vibration.

## Scope

The relevant problems are local: how an imported backup is handled and how data is stored. A backup file is limited in size and checked whole before anything is replaced. A backup you export is a plain file: keep it where only you can read it.
