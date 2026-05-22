From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.tkdnd: init at 2.9.5
Date: Fri, 22 May 2026 15:17:41 +0000
Message-ID: <518225.rc3289372959@nixpkgs.nixlore.dev>
In-Reply-To: <518225.patch.e710ac340df7@nixpkgs.nixlore.dev>
References: <518225@nixpkgs.nixlore.dev> <518225.patch.e710ac340df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518225#discussion_r3289372959
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix

Since #512443 we can use the finalAttrs pattern
