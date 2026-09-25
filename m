From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.bittorrent
Date: Fri, 25 Sep 2026 16:38:04 +0000
Message-ID: <495821.c5835940036@nixpkgs.nixlore.dev>
In-Reply-To: <495821@nixpkgs.nixlore.dev>
References: <495821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495821#issuecomment-5835940036
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just drop iptables support from the module and the package and require nftables.
