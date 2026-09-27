From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine-full: 12.9.0 -> 12.9.1
Date: Sun, 27 Sep 2026 02:35:45 +0000
Message-ID: <567316.c5852005892@nixpkgs.nixlore.dev>
In-Reply-To: <567316@nixpkgs.nixlore.dev>
References: <567316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567316#issuecomment-5852005892
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 567316 -p limine -p limine.passthru.tests`
Commit: [`45f06483c572a6c5f8844736ab362deb335c6bc3`](https://github.com/NixOS/nixpkgs/commit/45f06483c572a6c5f8844736ab362deb335c6bc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45f06483c572a6c5f8844736ab362deb335c6bc3..pull/567316/head))
Merge: [`c760618e95b1b2e15a807823b0a037c6718e897e`](https://github.com/NixOS/nixpkgs/commit/c760618e95b1b2e15a807823b0a037c6718e897e)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/36288631074/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 tests built:

- limine.passthru.tests.checksum
- limine.passthru.tests.bios
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.additionalFiles
- limine.passthru.tests.uefi
- limine.passthru.tests.specialisations

  :white_check_mark: 1 package built:

- limine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- limine

  :grey_question: 5 packages not supported on this runner:

- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.uefi
- limine.passthru.tests.specialisations
