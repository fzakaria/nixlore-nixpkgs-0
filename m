From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Action API xslt option allows JavaScript execution by administrators who are not interface administrators
Date: Thu, 05 Feb 2026 16:01:00 +0000
Message-ID: <487315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487315
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-67484](https://nvd.nist.gov/vuln/detail/CVE-2025-67484)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0125)
- affected package maintainers: cc @SuperSandro2000, @gshipunov, @tanneberger, @astro

## Description

Vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Api/ApiFormatXml.Php.

This issue affects MediaWiki: from * before 1.39.16, 1.43.6, 1.44.3, 1.45.1.

Affected packages
- `mediawiki` (1.43.5@nixos-25.05, 1.45.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487315
