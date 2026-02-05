From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: Update to 1.3.53
Date: Thu, 05 Feb 2026 16:41:06 +0000
Message-ID: <487331.c3854842233@nixpkgs.nixlore.dev>
In-Reply-To: <487331@nixpkgs.nixlore.dev>
References: <487331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487331#issuecomment-3854842233
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lgtm

Thanks! Sorry for the run-round. When I ran `nix-shell maintainers/scripts/update.nix --argstr package buildbox` in my Nixpkgs checkout on `master`, it reported a different version.

Still not sure why the bots weren't creating PRs, given manual runs of the script worked fine.
