From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: 1.2.18 -> 1.2.20
Date: Fri, 28 Nov 2025 19:40:55 +0000
Message-ID: <465300.r3519791345@nixpkgs.nixlore.dev>
In-Reply-To: <465300@nixpkgs.nixlore.dev>
References: <465300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465300#pullrequestreview-3519791345
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test succeeds:
```
nix-build -A nixosTests.ente
/nix/store/7zazzr4bsrwp64lnhdcl64y6kp6a3rdr-vm-test-run-ente
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465300`
Commit: `95a1ca2cdf8ffa6b717089083b2de2960dcfb677`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- museum

Reviewed-by: oddlama <oddlama@users.noreply.github.com>
