From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprsplit: 0.49.0 -> 0.50.1
Date: Thu, 24 Jul 2025 08:42:10 +0000
Message-ID: <427238.c3112584326@nixpkgs.nixlore.dev>
In-Reply-To: <427238@nixpkgs.nixlore.dev>
References: <427238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427238#issuecomment-3112584326
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably wait until [shezdy/hyprsplit#56](https://github.com/shezdy/hyprsplit/pull/56) is merged or the current build failures are otherwise fixed upstream, not sure how they'll update the tag on their end.

No, that's not true. Hyprland in nixpkgs is not following master, but is pinned to 0.50.1. hyprtrails 0.50.1 is compatible and builds fine with that version of hyprland.
