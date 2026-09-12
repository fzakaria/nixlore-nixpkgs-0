From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gvfs: 1.60.2 -> 1.60.3
Date: Sat, 12 Sep 2026 18:19:46 +0000
Message-ID: <562612.r5187480950@nixpkgs.nixlore.dev>
In-Reply-To: <562612@nixpkgs.nixlore.dev>
References: <562612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562612#pullrequestreview-5187480950
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `gvfs` builds on `x86_64-linux`
- Verified basic functionality by connecting to an FTP server in a VM (also `x86_64-linux`)

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
