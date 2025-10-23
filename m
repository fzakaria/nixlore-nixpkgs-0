From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: warn about trustedInterfaces
Date: Thu, 23 Oct 2025 21:42:48 +0000
Message-ID: <454518.c3439339714@nixpkgs.nixlore.dev>
In-Reply-To: <454518@nixpkgs.nixlore.dev>
References: <454518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454518#issuecomment-3439339714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two concerns:
- everyone needs to copy&paste that into their config which could be annoying.
- Tailscale has ACLs which mitigate this.
