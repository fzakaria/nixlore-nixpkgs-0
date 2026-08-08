From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] epiphany: fix CVE-2026-18487
Date: Sat, 08 Aug 2026 19:00:41 +0000
Message-ID: <550517.r4889474403@nixpkgs.nixlore.dev>
In-Reply-To: <550517@nixpkgs.nixlore.dev>
References: <550517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550517#pullrequestreview-4889474403
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `epiphany` builds on `x86_64-linux`
- Reproduced the security issue before the changes in this PR and couldn't reproduce it after the changes in this PR

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
