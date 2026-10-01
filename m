From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {zelda64,banjo}recomp: fix building with gcc16
Date: Thu, 01 Oct 2026 04:51:39 +0000
Message-ID: <568797.r5375108425@nixpkgs.nixlore.dev>
In-Reply-To: <568797@nixpkgs.nixlore.dev>
References: <568797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568797#pullrequestreview-5375108425
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

patches look reasonable. i can't build the software myself since i don't have the base ROMs necessary to make the requireFile happy. but as the maintainer, i'll defer to your testing here and go ahead and rubberstamp this. i can't imagine the patches would *break* anything unless they don't apply, and as far as i can tell, they look like they do.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
