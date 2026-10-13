From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] miniupnpd: require nftables, drop iptables support
Date: Tue, 13 Oct 2026 01:09:24 +0000
Message-ID: <566944.rc4253755810@nixpkgs.nixlore.dev>
In-Reply-To: <566944.rc4239886212@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev> <566944.rc4239886212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944#discussion_r4253755810
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix

Oh wow. Thanks for the link, it's an interesting bug. I will adjust the test as suggested and add a link to the bug explaining why we do it.
