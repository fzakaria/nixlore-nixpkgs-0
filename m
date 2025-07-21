From: "poseidon-rises" <poseidon-rises@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Mon, 21 Jul 2025 21:42:50 +0000
Message-ID: <426828.c3099275561@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3099275561
X-GitHub-Login: poseidon-rises
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pardon, it might be outside of scope but is `fromKDL` a goal too? I would (metaphorically) kill to not be locked into only JSON (or worse, TOML).

That just seems difficult on so many levels. I'm sure it could be done, but imo it's outside the scope of this PR, multiple home-manager programs need this pulled (zellij and niri off the top of my head).
