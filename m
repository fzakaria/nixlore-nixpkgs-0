From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vte: 0.84.0 -> 0.84.1
Date: Thu, 06 Aug 2026 17:47:24 +0000
Message-ID: <549806.r4877163087@nixpkgs.nixlore.dev>
In-Reply-To: <549806@nixpkgs.nixlore.dev>
References: <549806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549806#pullrequestreview-4877163087
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `vte` and `vte.passthru.tests` build on `x86_64-linux`
- Verified basic functionality of `blackbox-terminal` on `x86_64-linux`

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
