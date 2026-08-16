From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [roon-server] we're gonna need a change to our installPhase when 2.71.1684 or above lands in stable
Date: Sun, 16 Aug 2026 08:17:15 +0000
Message-ID: <552889.c5306494398@nixpkgs.nixlore.dev>
In-Reply-To: <552889@nixpkgs.nixlore.dev>
References: <552889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552889#issuecomment-5306494398
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up @DirectXMan12

This change has already hit stable: https://community.roonlabs.com/t/roon-2-71-hotfix-1683-is-live/323450

`v2.71.1683` (`hash = "sha256-z/8rORTsDUhgh2hfep62jMVeAvX/c5HW4vBkVnvhcQc=";`) requires this install phase. I'm running it locally now and it seems to work. A PR would be appreciated.
