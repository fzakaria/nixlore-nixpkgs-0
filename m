From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mspds: drop
Date: Sun, 15 Nov 2026 12:38:45 +0000
Message-ID: <588579.r5910762237@nixpkgs.nixlore.dev>
In-Reply-To: <588579@nixpkgs.nixlore.dev>
References: <588579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588579#pullrequestreview-5910762237
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Considering how long this package has been broken across all platforms, seems safe to drop.

mspds-bin is still available. Maybe mention that in a pkgs/top-level/aliases.nix throw?
