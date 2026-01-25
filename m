From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] signal-desktop{,-bin}: 7.85.0 -> 7.86.0
Date: Sun, 25 Jan 2026 22:21:58 +0000
Message-ID: <483210.r3704285940@nixpkgs.nixlore.dev>
In-Reply-To: <483210@nixpkgs.nixlore.dev>
References: <483210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483210#pullrequestreview-3704285940
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ofborg choked on rebuilding electron, verified manually that it builds and tests pass

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483210 --package nixosTests.signal-desktop --package signal-desktop`
Commit: `83d69daa8068eddb4e2623d0dabf45a54696a725`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.signal-desktop

  :white_check_mark: 1 package built:

- signal-desktop

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
