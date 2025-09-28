From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] beetsPackages.alternatives: 0.13.3 -> 0.13.4
Date: Sun, 28 Sep 2025 09:59:19 +0000
Message-ID: <445208.c3342754405@nixpkgs.nixlore.dev>
In-Reply-To: <445208@nixpkgs.nixlore.dev>
References: <445208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445208#issuecomment-3342754405
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My beets build is still failing.

If you mean the failures with `copyartifacts` and `filetote`... these also fail for the merge-base (bd9861062ce030e486c92822dca78f552fae41d5), so they should be unrelated to the changes here.
