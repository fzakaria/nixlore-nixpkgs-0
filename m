From: "borisiua" <borisiua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Sun, 26 Apr 2026 15:18:41 +0000
Message-ID: <474746.c4322344073@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4322344073
X-GitHub-Login: borisiua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also having connection issues with amnezia-vpn. This is when connecting to a self hosted amnezia server. Connecting with awg-quick from the same machine, with the same config file works just fine. But with amnezia-vpn the handshake doesn't even complete.
> 
> Might just be an upstream bug though, not sure.

Could anyone please make `awg-quick` setup guide for nixos? Unfortunately there is no info anywhere, and only found that this is the only way currently to make amnezia client work on nixos, since the main gui client is broken at this moment
