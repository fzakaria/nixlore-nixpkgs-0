From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] istioctl: 1.28.0 -> 1.28.6
Date: Mon, 11 May 2026 21:36:57 +0000
Message-ID: <518708.r4267589634@nixpkgs.nixlore.dev>
In-Reply-To: <518708@nixpkgs.nixlore.dev>
References: <518708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518708#pullrequestreview-4267589634
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I don't think the ctl is really affected by this, but since the version is still getting security updates it's best to play it safe.

Yeah me too. Since, for once, we have an easy way out with a properly maintained branch upstream I prefer not risking it.

Anyway, it looks good, let's merge.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518708`
Commit: `3861cea0534b8e081d0da60672ef84bd9e2cfb25`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- istioctl

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
