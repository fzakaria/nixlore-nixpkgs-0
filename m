From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.19.0 -> 0.22.0
Date: Mon, 22 Jun 2026 06:21:23 +0000
Message-ID: <532665.rc3450162160@nixpkgs.nixlore.dev>
In-Reply-To: <532665.patch.4cc6296c7970@nixpkgs.nixlore.dev>
References: <532665@nixpkgs.nixlore.dev> <532665.patch.4cc6296c7970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532665#discussion_r3450162160
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix

They dropped `jsonschema` dependency so we should drop it from nixpkgs too.
