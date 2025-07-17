From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 16:38:17 +0000
Message-ID: <425831.rc2213819241@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213294001@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213294001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213819241
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/created.yml b/.github/workflows/created.yml

It's mostly useless for bumps but great for `init at` PRs. A large chunk of the stale PRs are package and nixos module additions. The :+1:'s help determine whether the package/module should be in nixpkgs or not. The ghostty example is an outlier, i usually only start looking at `init at` PRs if it has 3+ approvals or 3-5+ upvotes.
