From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankacoder: migrate to finalAttrs, use installFonts
Date: Thu, 04 Jun 2026 22:00:00 +0000
Message-ID: <528044.rc3359130169@nixpkgs.nixlore.dev>
In-Reply-To: <528044.patch.04f5d2a224d4@nixpkgs.nixlore.dev>
References: <528044@nixpkgs.nixlore.dev> <528044.patch.04f5d2a224d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528044#discussion_r3359130169
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankacoder/package.nix b/pkgs/by-name/an/ankacoder/package.nix

We could use `installFonts` for this!
