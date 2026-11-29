From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] iocaine: 3.5.1 -> 3.6.0; nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Sun, 29 Nov 2026 23:39:22 +0000
Message-ID: <594673.rc4733731065@nixpkgs.nixlore.dev>
In-Reply-To: <594673.r6105413059@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev> <594673.r6105413059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673#discussion_r4733731065
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nam-shub-of-enki/pgpgpg.nix b/pkgs/by-name/na/nam-shub-of-enki/pgpgpg.nix

Shouldn't this be a separate package instead? Overriding this is going to be difficult, and as far as I can tell this isn't a source build?
