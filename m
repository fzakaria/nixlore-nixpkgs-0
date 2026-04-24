From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 13:59:29 +0000
Message-ID: <511524.rc3138178719@nixpkgs.nixlore.dev>
In-Reply-To: <511524.rc3137714643@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.rc3137714643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3138178719
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/Cli/default.nix b/pkgs/development/lean-modules/Cli/default.nix

Done — switched to `finalAttrs` with `tag = "v\${finalAttrs.version}"`, comment moved next to version.
