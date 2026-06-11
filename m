From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Thu, 11 Jun 2026 00:46:13 +0000
Message-ID: <530537.c4676130485@nixpkgs.nixlore.dev>
In-Reply-To: <530537@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#issuecomment-4676130485
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quake3arena error unrelated:

       > Quake 3 Arena requires the original pak0.pk3 file, from any legal source of the game.
       >
       > This could be an old CD-ROM you have lying around or you can try to buy the game.
       >
       > To my knowledge the Steam Quake-Collection-Package, is about the last legal way to get it.
       >
       > Please note, there are plenty of versions of this file online like:
       >
       > - https://github.com/nrempel/q3-server/raw/master/baseq3/pak0.pk3
       > - https://archive.org/details/quake-3-arena
       >
       > However, none of these have the blessing of ID-Software and thus do not qualify.
       >
       > Once you download a version or checked your old CD-ROM, locate the pak0.pk3 file
       > inside the baseq3 folder and then run the following command on it:
       >
       > nix-prefetch-url file:///path/to/baseq3/pak0.pk3
