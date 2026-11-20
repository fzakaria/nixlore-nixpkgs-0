From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: patch CVE-2026-130156 and GHSA-cf4p-fcvr-78pp
Date: Fri, 20 Nov 2026 11:05:05 +0000
Message-ID: <590743.c7037925235@nixpkgs.nixlore.dev>
In-Reply-To: <590743@nixpkgs.nixlore.dev>
References: <590743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590743#issuecomment-7037925235
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#590743](https://github.com/NixOS/nixpkgs/pull/590743)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590743 --tests`
Commit: [`d1b7ff99a57554cad9e792ca8ffc764a1c29ad0d`](https://github.com/NixOS/nixpkgs/commit/d1b7ff99a57554cad9e792ca8ffc764a1c29ad0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1b7ff99a57554cad9e792ca8ffc764a1c29ad0d..pull/590743/head))
Merge: [`674a95cc2759a309ba5a4800a8c13442dbee1312`](https://github.com/NixOS/nixpkgs/commit/674a95cc2759a309ba5a4800a8c13442dbee1312)

Logs: https://github.com/diogotcorreia/nixpkgs-review-gha/actions/runs/44723677652/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- bazarr.tests.smoke-test

  :white_check_mark: 1 package built:

- bazarr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bazarr

  :grey_question: 1 package not supported on this runner:

- bazarr.tests.smoke-test

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bazarr

  :grey_question: 1 package not supported on this runner:

- bazarr.tests.smoke-test
