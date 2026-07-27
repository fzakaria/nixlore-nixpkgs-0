From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Mon, 27 Jul 2026 13:22:04 +0000
Message-ID: <541813.c5091853004@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5091853004
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apple-music suffers the same issue as nd-lyrics as the stem [is documented to be `apple-music`](https://github.com/navidrome/apple-music-plugin#installation) so I'm thinking that one should change (LMK if you feel differently), I'll note it in the breaking changes but I'll revert discord.
