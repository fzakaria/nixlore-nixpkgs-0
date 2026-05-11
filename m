From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 11 May 2026 21:18:01 +0000
Message-ID: <514080.c4425269517@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#issuecomment-4425269517
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514080 --package tests.trivial-builders.writeTextFile`
Commit: `c0a08aa183640e3bdf8be508fe20d601f9d9cd54`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- tests.trivial-builders.writeTextFile.deprecated-checkPhase-compatibility
- tests.trivial-builders.writeTextFile.deprecated-checkPhase-mitigated-by-empty-string
- tests.trivial-builders.writeTextFile.deprecated-checkPhase-mitigated-by-null
- tests.trivial-builders.writeTextFile.deprecated-checkPhase-no-repeat
- tests.trivial-builders.writeTextFile.deprecated-postCheck-compatibility
- tests.trivial-builders.writeTextFile.deprecated-postCheck-mitigated-by-empty-string
- tests.trivial-builders.writeTextFile.deprecated-postCheck-mitigated-by-null
- tests.trivial-builders.writeTextFile.deprecated-postCheck-no-repeat
- tests.trivial-builders.writeTextFile.deprecated-postCheck-no-repeat-with-checkPhase
- tests.trivial-builders.writeTextFile.deprecated-preCheck-compatibility
- tests.trivial-builders.writeTextFile.deprecated-preCheck-mitigated-by-empty-string
- tests.trivial-builders.writeTextFile.deprecated-preCheck-mitigated-by-null
- tests.trivial-builders.writeTextFile.deprecated-preCheck-no-repeat
- tests.trivial-builders.writeTextFile.deprecated-preCheck-no-repeat-with-checkPhase
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- tests.trivial-builders.writeTextFile.deprecated-checkPhase-compatibility
- tests.trivial-builders.writeTextFile.deprecated-checkPhase-mitigated-by-empty-string
- tests.trivial-builders.writeTextFile.deprecated-checkPhase-mitigated-by-null
- tests.trivial-builders.writeTextFile.deprecated-checkPhase-no-repeat
- tests.trivial-builders.writeTextFile.deprecated-postCheck-compatibility
- tests.trivial-builders.writeTextFile.deprecated-postCheck-mitigated-by-empty-string
- tests.trivial-builders.writeTextFile.deprecated-postCheck-mitigated-by-null
- tests.trivial-builders.writeTextFile.deprecated-postCheck-no-repeat
- tests.trivial-builders.writeTextFile.deprecated-postCheck-no-repeat-with-checkPhase
- tests.trivial-builders.writeTextFile.deprecated-preCheck-compatibility
- tests.trivial-builders.writeTextFile.deprecated-preCheck-mitigated-by-empty-string
- tests.trivial-builders.writeTextFile.deprecated-preCheck-mitigated-by-null
- tests.trivial-builders.writeTextFile.deprecated-preCheck-no-repeat
- tests.trivial-builders.writeTextFile.deprecated-preCheck-no-repeat-with-checkPhase
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name
