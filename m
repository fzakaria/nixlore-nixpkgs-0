From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jellyfin-media-player
Date: Tue, 25 Nov 2025 11:44:07 +0000
Message-ID: <437865.c3575241570@nixpkgs.nixlore.dev>
In-Reply-To: <437865@nixpkgs.nixlore.dev>
References: <437865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437865#issuecomment-3575241570
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jellyfin-media-player qt6 branch https://github.com/mio-19/nurpkgs/tree/bba2f2e4f1459ac2c98ff601dbaf1891160fc30a/pkgs/jellyfin-media-player

Jellyfin Media Player's QT6 PR has now been merged into master. So once a new release lands it can be updated in NixPkgs too.
Until then it might be worthwhile updating your NUR to include the new merged PR in master.
See https://github.com/jellyfin/jellyfin-media-player/pull/599
