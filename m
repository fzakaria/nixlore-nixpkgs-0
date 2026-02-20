From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WordPress hCaptcha for WP plugin <= 4.22.0 - Broken Access Control vulnerability
Date: Fri, 20 Feb 2026 07:54:55 +0000
Message-ID: <492396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492396
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25315](https://nvd.nist.gov/vuln/detail/CVE-2026-25315)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0290)

## Description

Missing Authorization vulnerability in hcaptcha hCaptcha for WP hcaptcha-for-forms-and-more allows Exploiting Incorrectly Configured Access Control Security Levels.This issue affects hCaptcha for WP: from n/a through <= 4.22.0.

Affected packages
- `wordpressPackages.plugins.hcaptcha-for-forms-and-more` (4.12.0@nixos-25.11, 4.22.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492396
