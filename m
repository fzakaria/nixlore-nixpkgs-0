From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sun, 18 Oct 2026 10:05:52 +0000
Message-ID: <575149.rc4306609977@nixpkgs.nixlore.dev>
In-Reply-To: <575149.rc4304543087@nixpkgs.nixlore.dev>
References: <575149@nixpkgs.nixlore.dev> <575149.rc4304543087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149#discussion_r4306609977
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
> @@ -0,0 +1,82 @@
> +{

This derivation is also technically simple enough to not be copyrightable. There is no way of achieving a working derivation that doesn't include quite exactly what algernon did. That said, I would prefer to keep their copyright. We cannot use SPDX headers as that is not the standard in Nixpkgs, but perhaps there can be another way to display their original authorship. Maybe a commit tag?
