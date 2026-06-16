From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gibberish-detector: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Tue, 16 Jun 2026 12:28:01 +0000
Message-ID: <532306.c4718725671@nixpkgs.nixlore.dev>
In-Reply-To: <532306@nixpkgs.nixlore.dev>
References: <532306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532306#issuecomment-4718725671
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 532306`
Commit: [`053b78277da4a9af0c2e801dc77a015f35006b36`](https://github.com/NixOS/nixpkgs/commit/053b78277da4a9af0c2e801dc77a015f35006b36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/053b78277da4a9af0c2e801dc77a015f35006b36..pull/532306/head))
Merge: [`e0595c3b7dc3a1b4797fa7e9a5d77f7f0d99a1f7`](https://github.com/NixOS/nixpkgs/commit/e0595c3b7dc3a1b4797fa7e9a5d77f7f0d99a1f7)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/27616820651

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :white_check_mark: 7 packages built:

- detect-secrets (python313Packages.detect-secrets)
- gibberish-detector (python313Packages.gibberish-detector)
- prowler
- python313Packages.bc-detect-secrets
- python314Packages.bc-detect-secrets
- python314Packages.detect-secrets
- python314Packages.gibberish-detector

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :white_check_mark: 7 packages built:

- detect-secrets (python313Packages.detect-secrets)
- gibberish-detector (python313Packages.gibberish-detector)
- prowler
- python313Packages.bc-detect-secrets
- python314Packages.bc-detect-secrets
- python314Packages.detect-secrets
- python314Packages.gibberish-detector

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :white_check_mark: 7 packages built:

- detect-secrets (python313Packages.detect-secrets)
- gibberish-detector (python313Packages.gibberish-detector)
- prowler
- python313Packages.bc-detect-secrets
- python314Packages.bc-detect-secrets
- python314Packages.detect-secrets
- python314Packages.gibberish-detector
