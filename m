From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashgbx: 4.4 -> 5.1
Date: Tue, 10 Feb 2026 06:12:53 +0000
Message-ID: <468780.c3875541175@nixpkgs.nixlore.dev>
In-Reply-To: <468780@nixpkgs.nixlore.dev>
References: <468780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468780#issuecomment-3875541175
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally had time to debug this and have a fix on my branch https://github.com/grahamnorris/nixpkgs/tree/flashgbx-update-to-4.6.

Tested that GUI opens on x86_64 nixos and aarch64 nix-darwin.

What is the best way to move forward here? Do we change the source branch for this MR or do I create a new MR with my changes?
