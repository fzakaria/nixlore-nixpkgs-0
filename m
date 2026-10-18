From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 18 Oct 2026 17:50:45 +0000
Message-ID: <538226.r5564133506@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#pullrequestreview-5564133506
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be breaking in the nixpkgs-review gha:

## :x: `nixpkgs-review` result for [#538226](https://github.com/NixOS/nixpkgs/pull/538226)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 538226`
Commit: [`b3dc2d93b877c4483823c93c3f602300eabbb52b`](https://github.com/NixOS/nixpkgs/commit/b3dc2d93b877c4483823c93c3f602300eabbb52b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3dc2d93b877c4483823c93c3f602300eabbb52b..pull/538226/head))
Merge: [`8db6a8ba9b625bb1cddf4d7cfb4ac1c00ce9ecbf`](https://github.com/NixOS/nixpkgs/commit/8db6a8ba9b625bb1cddf4d7cfb4ac1c00ce9ecbf)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/39149618973/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- steamWithMillennium

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
