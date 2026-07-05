From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: reduce closure size
Date: Sun, 05 Jul 2026 08:28:26 +0000
Message-ID: <538599.c4885388620@nixpkgs.nixlore.dev>
In-Reply-To: <538599@nixpkgs.nixlore.dev>
References: <538599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538599#issuecomment-4885388620
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538599 --additional-package dnsdist.tests`
Commit: [`10aa234f739501122b13f52feba0046d50cc8081`](https://github.com/NixOS/nixpkgs/commit/10aa234f739501122b13f52feba0046d50cc8081) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10aa234f739501122b13f52feba0046d50cc8081..pull/538599/head))
Merge: [`7ca79905b326b961af66fb8f726d59fcd86ff237`](https://github.com/NixOS/nixpkgs/commit/7ca79905b326b961af66fb8f726d59fcd86ff237)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/28734455107/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- dnsdist
- dnsdist.tests.base
- dnsdist.tests.dnscrypt

---
### `aarch64-linux`
:x: 2 packages still failing to build (also failed on master):

- dnsdist.tests.base
- dnsdist.tests.dnscrypt
:white_check_mark: 1 package built:

- dnsdist
