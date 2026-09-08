From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtrack: security issues < 2026.2.18788
Date: Tue, 08 Sep 2026 06:26:37 +0000
Message-ID: <561157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561157
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2536)

## [CVE-2026-75048](https://nvd.nist.gov/vuln/detail/CVE-2026-75048)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18068 stored XSS via the fenced …**
In JetBrains YouTrack before 2026.2.18068 stored XSS via the fenced code-block language label was possible

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-75044](https://nvd.nist.gov/vuln/detail/CVE-2026-75044)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains YouTrack before 2025.3.156085, 2026.1.13914, 2026.2.18095 missing authorisation allowed …**
In JetBrains YouTrack before 2025.3.156085,
2026.1.13914,
2026.2.18095 missing authorisation allowed an authenticated user to delete arbitrary entities via the mailbox endpoint

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86488](https://nvd.nist.gov/vuln/detail/CVE-2026-86488)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 iDOR via the watchRules and …**
In JetBrains YouTrack before 2026.2.18634 iDOR via the watchRules and issueListConfig endpoints exposed private saved searches

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86484](https://nvd.nist.gov/vuln/detail/CVE-2026-86484)

**4.6 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 angularJS template injection in assignee …**
In JetBrains YouTrack before 2026.2.18634 angularJS template injection in assignee names led to stored XSS

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86496](https://nvd.nist.gov/vuln/detail/CVE-2026-86496)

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

**In JetBrains YouTrack before 2026.2.18769 missing access control on Helpdesk …**
In JetBrains YouTrack before 2026.2.18769 missing access control on Helpdesk authorized reporters exposed reporter email addresses

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86495](https://nvd.nist.gov/vuln/detail/CVE-2026-86495)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18687 missing permission checks allowed creating …**
In JetBrains YouTrack before 2026.2.18687 missing permission checks allowed creating knowledge base articles in inaccessible projects

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86487](https://nvd.nist.gov/vuln/detail/CVE-2026-86487)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 a crafted WebSocket message allowed …**
In JetBrains YouTrack before 2026.2.18634 a crafted WebSocket message allowed read-only whiteboard users to modify canvas content

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86479](https://nvd.nist.gov/vuln/detail/CVE-2026-86479)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18788, 2026.1.14055, 2025.3.161254 missing authorisation allowed …**
In JetBrains YouTrack before 2026.2.18788,
2026.1.14055,
2025.3.161254 missing authorisation allowed access to restricted REST API resources via IDOR

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86491](https://nvd.nist.gov/vuln/detail/CVE-2026-86491)

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:H/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 stored XSS was possible via …**
In JetBrains YouTrack before 2026.2.18634 stored XSS was possible via project and organization icon uploads

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-75046](https://nvd.nist.gov/vuln/detail/CVE-2026-75046)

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

**In JetBrains YouTrack before 2026.2.18112 an authenticated user could enumerate …**
In JetBrains YouTrack before 2026.2.18112 an authenticated user could enumerate accounts via the users search endpoint

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-75045](https://nvd.nist.gov/vuln/detail/CVE-2026-75045)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2025.3.156085, 2026.1.13913, 2026.2.18112 an unauthenticated attacker …**
In JetBrains YouTrack before 2025.3.156085,
2026.1.13913,
2026.2.18112 an unauthenticated attacker could download database backups via shared draft signature

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86493](https://nvd.nist.gov/vuln/detail/CVE-2026-86493)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 improper permission checks allowed read-only …**
In JetBrains YouTrack before 2026.2.18634 improper permission checks allowed read-only users to create and modify whiteboard cards

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86486](https://nvd.nist.gov/vuln/detail/CVE-2026-86486)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 the generic VCS webhook handler …**
In JetBrains YouTrack before 2026.2.18634 the generic VCS webhook handler failed open when its secret was blank

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86483](https://nvd.nist.gov/vuln/detail/CVE-2026-86483)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 stored XSS via a custom …**
In JetBrains YouTrack before 2026.2.18634 stored XSS via a custom field on Agile board cards was possible

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86490](https://nvd.nist.gov/vuln/detail/CVE-2026-86490)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 improper permission checks allowed overwriting …**
In JetBrains YouTrack before 2026.2.18634 improper permission checks allowed overwriting of bundled apps via the app import endpoint

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86482](https://nvd.nist.gov/vuln/detail/CVE-2026-86482)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains YouTrack before 2026.2.18634 unchecked group membership changes allowed …**
In JetBrains YouTrack before 2026.2.18634 unchecked group membership changes allowed privilege escalation

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86497](https://nvd.nist.gov/vuln/detail/CVE-2026-86497)

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18769 changing a mailbox host without …**
In JetBrains YouTrack before 2026.2.18769 changing a mailbox host without re-authentication allowed a project administrator to exfiltrate stored mailbox credentials

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86485](https://nvd.nist.gov/vuln/detail/CVE-2026-86485)

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 iP spoofing via HTTP headers …**
In JetBrains YouTrack before 2026.2.18634 iP spoofing via HTTP headers allowed forged Bitbucket webhooks

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86481](https://nvd.nist.gov/vuln/detail/CVE-2026-86481)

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

**In JetBrains YouTrack before 2026.2.18634 signed URL reuse allowed disclosure …**
In JetBrains YouTrack before 2026.2.18634 signed URL reuse allowed disclosure of restricted project icons

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86492](https://nvd.nist.gov/vuln/detail/CVE-2026-86492)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 a shared token cache allowed …**
In JetBrains YouTrack before 2026.2.18634 a shared token cache allowed cross-tenant theft of GitHub App installation tokens

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86494](https://nvd.nist.gov/vuln/detail/CVE-2026-86494)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 cloning a whiteboard allowed unauthorized …**
In JetBrains YouTrack before 2026.2.18634 cloning a whiteboard allowed unauthorized changes to links on inaccessible issues

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-86489](https://nvd.nist.gov/vuln/detail/CVE-2026-86489)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.18634 an IDOR in the user …**
In JetBrains YouTrack before 2026.2.18634 an IDOR in the user profile API disclosed private issues and starred folders across organizations

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561157
