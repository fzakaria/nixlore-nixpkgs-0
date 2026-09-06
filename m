From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] perlPackages.NetOAuth: 0.28 -> 0.33
Date: Sun, 06 Sep 2026 21:45:41 +0000
Message-ID: <560696.r5126709778@nixpkgs.nixlore.dev>
In-Reply-To: <560696@nixpkgs.nixlore.dev>
References: <560696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560696#pullrequestreview-5126709778
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Includes a BC but the BC is needed for security fix. Not direct consumer in nixpkgs, it should be fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560696`
Commit: `f41d7f335578cbef1c1d76193cc9f47526e6507f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perlPackages.NetOAuth (perl5Packages.NetOAuth)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
