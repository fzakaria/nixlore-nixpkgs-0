From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avidemux: Video preview not visible on wayland
Date: Thu, 25 Sep 2025 22:08:10 +0000
Message-ID: <445657.c3336089627@nixpkgs.nixlore.dev>
In-Reply-To: <445657@nixpkgs.nixlore.dev>
References: <445657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445657#issuecomment-3336089627
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a known issue for 5 years, I think it makes sense to set it.
https://forum.zorin.com/t/avidemux-does-not-work-properly-on-wayland/45668/4 mentions that the flatpak "works" but after testing, it's only because it's using x11 anyway.
