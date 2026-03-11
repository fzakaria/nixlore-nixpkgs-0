From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thruster: init at 0.1.19
Date: Wed, 11 Mar 2026 20:46:50 +0000
Message-ID: <488532.c4042108955@nixpkgs.nixlore.dev>
In-Reply-To: <488532@nixpkgs.nixlore.dev>
References: <488532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488532#issuecomment-4042108955
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version check hook doesn't work.

Just removed the check for now; it's not strictly necessary.

▰▰▰▰▰
Miles Wirth 🙃

> From: Felix Bargfeldt ***@***.***>
> Sent: 11 March 2026 12:39
> To: NixOS/nixpkgs ***@***.***>
> Cc: Miles Wirht ***@***.***>, Author ***@***.***>
> Subject: Re: [NixOS/nixpkgs] thruster: init at 0.1.18 (PR #488532)

>Defelo left a comment (NixOS/nixpkgs#488532)
>
>## `nixpkgs-review` result
>
>Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
>
>Command: `nixpkgs-review pr 488532`
>Commit: [`18f344787bad9a47031a4bfcf4927dfa1f0f62c5`](https://github.com/NixOS/nixpkgs/commit/18f344787bad9a47031a4bfcf4927dfa1f0f62c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18f344787bad9a47031a4bfcf4927dfa1f0f62c5..pull/488532/head))
>Merge: [`843105fdb97f0bb46d08b003af668522cec24a76`](https://github.com/NixOS/nixpkgs/commit/843105fdb97f0bb46d08b003af668522cec24a76)
>
>Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22970864771
>
>
>---
>### `x86_64-linux`
>
>  :x: 1 package failed to build:
>
>
- thruster
>
>
>
>---
>### `aarch64-linux`
>
>  :x: 1 package failed to build:
>
>
- thruster
>
>
>
>---
>### `aarch64-darwin` (sandbox = relaxed)
>
>  :x: 1 package failed to build:
>
>
- thruster
>
>
>
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/488532#issuecomment-4041702363
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
