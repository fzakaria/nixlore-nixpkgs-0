From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sat, 17 Oct 2026 21:17:09 +0000
Message-ID: <575149.rc4304543087@nixpkgs.nixlore.dev>
In-Reply-To: <575149.patch.e2154dab0d98@nixpkgs.nixlore.dev>
References: <575149@nixpkgs.nixlore.dev> <575149.patch.e2154dab0d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149#discussion_r4304543087
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
> @@ -0,0 +1,82 @@
> +{

Shouldn't we& preserve SPDX headers here? algernon is still the copyright holder for much of the code this is based on, and SPDX header is a pretty easy way to preserve the notice that is required by MIT license.
