From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mullvad-vpn: mullvad sets up nftables regardless of system settings
Date: Mon, 24 Nov 2025 00:53:30 +0000
Message-ID: <464331.c3568599411@nixpkgs.nixlore.dev>
In-Reply-To: <464331@nixpkgs.nixlore.dev>
References: <464331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464331#issuecomment-3568599411
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.17 kernel doesn't seem to permit iptables by default anymore, so that's possibly related.
