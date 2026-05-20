From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spades: fix build with gcc 15
Date: Wed, 20 May 2026 10:06:30 +0000
Message-ID: <520341.rc3273019871@nixpkgs.nixlore.dev>
In-Reply-To: <520341.rc3250049421@nixpkgs.nixlore.dev>
References: <520341@nixpkgs.nixlore.dev> <520341.rc3250049421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520341#discussion_r3273019871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix

Not only rendered wrong but also applied it wrong.  Fixed manually afterwards.
