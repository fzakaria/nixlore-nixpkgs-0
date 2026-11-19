From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: clean up channel blockers and add reasons
Date: Thu, 19 Nov 2026 15:12:19 +0000
Message-ID: <588573.c7013163452@nixpkgs.nixlore.dev>
In-Reply-To: <588573@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573#issuecomment-7013163452
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The set looks pretty small now.  I personally care more for `nixos-unstable` and `nixos-YY.MM`, but `nixpkgs-unstable` is probably still important and could provide more assurances.  It's the default for flakes, I think.
