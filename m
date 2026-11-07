From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: fix build with system libs
Date: Sat, 07 Nov 2026 21:52:03 +0000
Message-ID: <584683.c6713488262@nixpkgs.nixlore.dev>
In-Reply-To: <584683@nixpkgs.nixlore.dev>
References: <584683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584683#issuecomment-6713488262
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`db6eccd`](https://github.com/Defelo/nixpkgs-review-gha/commit/db6eccd7c2440c4a0fc98f6483e59de7662a6e11))

Command: `nixpkgs-review pr 584683`
Commit: [`4bab073cc6c0669c8116767e90e7a493eb898086`](https://github.com/NixOS/nixpkgs/commit/4bab073cc6c0669c8116767e90e7a493eb898086) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bab073cc6c0669c8116767e90e7a493eb898086..pull/584683/head))
Merge: [`9d2607cf91313ed4b6727f7f9f5c2bff7bec91a1`](https://github.com/NixOS/nixpkgs/commit/9d2607cf91313ed4b6727f7f9f5c2bff7bec91a1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/42414782074/attempts/1

---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on master):

- nickel
- nls

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nickel
- nls

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nickel
- nls
