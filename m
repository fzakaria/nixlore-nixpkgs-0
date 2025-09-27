From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: unnecessary dependency on swaybg
Date: Sat, 27 Sep 2025 18:29:42 +0000
Message-ID: <446378.c3341965916@nixpkgs.nixlore.dev>
In-Reply-To: <446378@nixpkgs.nixlore.dev>
References: <446378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446378#issuecomment-3341965916
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be a breaking change for NixOS users who set `extraPackages`, and for all users who don't use the NixOS module (including non-NixOS users).
