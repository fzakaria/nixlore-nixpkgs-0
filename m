From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: support zfs-mount-generator
Date: Thu, 07 May 2026 16:23:03 +0000
Message-ID: <517731.c4398952643@nixpkgs.nixlore.dev>
In-Reply-To: <517731@nixpkgs.nixlore.dev>
References: <517731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731#issuecomment-4398952643
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I normally let zfs mount anything besides /, /nix, but I can see how some would prefer using systemd for this.

Is it possible to extend or add a nixos test for this capability?
