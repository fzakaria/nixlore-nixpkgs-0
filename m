From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: You track: security issues < 2026.2.16593
Date: Sat, 27 Jun 2026 08:38:01 +0000
Message-ID: <535945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535945
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2010)

## [CVE-2026-49370](https://nvd.nist.gov/vuln/detail/CVE-2026-49370)

**3.4 LOW** | CVSS:3.1/AV:N/AC:L/PR:H/UI:R/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.1.13162 information disclosure was possible on …**
In JetBrains YouTrack before 2026.1.13162 information disclosure was possible on fetchApp requests

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.12458@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-57926](https://nvd.nist.gov/vuln/detail/CVE-2026-57926)

**2.6 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.16593 the websandbox bridge was vulnerable …**
In JetBrains YouTrack before 2026.2.16593 the websandbox bridge was vulnerable to a prototype pollution attack

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13570@nixos-26.05
  - 2026.1.13570@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-57925](https://nvd.nist.gov/vuln/detail/CVE-2026-57925)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.16593 improper access control allowed reading …**
In JetBrains YouTrack before 2026.2.16593 improper access control allowed reading saved queries and tags

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13570@nixos-26.05
  - 2026.1.13570@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-57924](https://nvd.nist.gov/vuln/detail/CVE-2026-57924)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.16593 default role configuration exposed excessive …**
In JetBrains YouTrack before 2026.2.16593 default role configuration exposed excessive user profile details

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13570@nixos-26.05
  - 2026.1.13570@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-57922](https://nvd.nist.gov/vuln/detail/CVE-2026-57922)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.16593 project settings disclosure via the …**
In JetBrains YouTrack before 2026.2.16593 project settings disclosure via the MCP was possible

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13570@nixos-26.05
  - 2026.1.13570@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-57923](https://nvd.nist.gov/vuln/detail/CVE-2026-57923)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.16593 improper authorisation in the app …**
In JetBrains YouTrack before 2026.2.16593 improper authorisation in the app configurations endpoint allowed modifying project settings

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13570@nixos-26.05
  - 2026.1.13570@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-57921](https://nvd.nist.gov/vuln/detail/CVE-2026-57921)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.16593 improper access control allowed reading …**
In JetBrains YouTrack before 2026.2.16593 improper access control allowed reading users' private data via the comment templates endpoint

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13570@nixos-26.05
  - 2026.1.13570@nixos-unstable
Affected package maintainers: cc @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535945
