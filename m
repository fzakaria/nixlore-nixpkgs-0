From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 3.0.7 -> 3.2.2
Date: Wed, 11 Nov 2026 21:38:30 +0000
Message-ID: <586336.c6807645482@nixpkgs.nixlore.dev>
In-Reply-To: <586336@nixpkgs.nixlore.dev>
References: <586336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586336#issuecomment-6807645482
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586336 --tests`
Commit: [`149326e0f59987e782aa1d135c977fb6bd717c56`](https://github.com/NixOS/nixpkgs/commit/149326e0f59987e782aa1d135c977fb6bd717c56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/149326e0f59987e782aa1d135c977fb6bd717c56..pull/586336/head))
Merge: [`877accdcc6822325dcf3fed3932bfb357e53541e`](https://github.com/NixOS/nixpkgs/commit/877accdcc6822325dcf3fed3932bfb357e53541e)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/43102718423/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- duplicity.tests.version
- duplicity.tests.nixos

  :white_check_mark: 3 packages built:

- duplicity
- duply
- deja-dup

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- duplicity.tests.version
- duplicity.tests.nixos

  :white_check_mark: 3 packages built:

- duplicity
- duply
- deja-dup

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- duplicity
- duplicity.tests.version
- duply
