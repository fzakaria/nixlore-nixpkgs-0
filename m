From: "MacDefender" <MacDefender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayland & prismlauncher
Date: Sat, 25 Oct 2025 07:25:05 +0000
Message-ID: <455247.c3446058018@nixpkgs.nixlore.dev>
In-Reply-To: <455247@nixpkgs.nixlore.dev>
References: <455247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455247#issuecomment-3446058018
X-GitHub-Login: MacDefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have prismlauncher in my flake but also get this wayland broken message on my Mac (aarch64-darwin). I guess that maybe gtk4 is the problem here as gtk4 in the past already hat problems with broken wayland on darwin?
