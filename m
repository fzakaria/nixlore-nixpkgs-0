From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Thu, 28 Aug 2025 21:44:08 +0000
Message-ID: <436806.rc2308616918@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2304253750@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2304253750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2308616918
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/fau.nix b/pkgs/by-name/an/animdustry/fau.nix

This file was meant to serve as a helper that provides both the `fau` source and derivation as inputs for Animdustry. However, I couldn't find a way to extract the `src` attribute directly from the derivation. If you have any insights on this, I would appreciate it.
