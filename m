From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do we still want to recommend the NUR?
Date: Thu, 27 Nov 2025 09:30:13 +0000
Message-ID: <465472.c3584923246@nixpkgs.nixlore.dev>
In-Reply-To: <465472@nixpkgs.nixlore.dev>
References: <465472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465472#issuecomment-3584923246
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inthesquarehole Is `nixpkgs` not a community-driven project? I never got the impression of it as a corporate effort.

Also, for highly complex and not fully ready software, vendoring a flake/default.nix in the software's repo is fine, as suggested (many softwares do this already, and adding to NUR itself requires it).

NUR may not be worthless (and it doesn't seem to be implied in the original issue), but it seems to not make much sense to make it an official recommendation, especially since it is not maintained officially.
