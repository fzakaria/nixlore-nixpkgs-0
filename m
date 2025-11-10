From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 10 Nov 2025 17:52:21 +0000
Message-ID: <459520.c3513158554@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3513158554
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try enabling nftables? @Anseryde 
(`networking.nftables.enable`)
