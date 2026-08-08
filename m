From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.difftastic: patch executable path
Date: Sat, 08 Aug 2026 11:05:10 +0000
Message-ID: <550447.r4888685734@nixpkgs.nixlore.dev>
In-Reply-To: <550447@nixpkgs.nixlore.dev>
References: <550447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550447#pullrequestreview-4888685734
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would assume that `pkgs.difftastic` should be installed alongside `emacsPackages.difftastic`, in which case I’m not sure why would this change be needed.

What am I missing?

Also, @jian-lin, what do you think?
