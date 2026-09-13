From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sun, 13 Sep 2026 12:00:31 +0000
Message-ID: <528328.c5653127186@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-5653127186
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to RimSort 1.13.2 and hopefully fixed forcing the use of Nix-resolved binaries for SteamCMD, e.g., when downloading mods in bulk (> 25 mods at once) through SteamCMD.
