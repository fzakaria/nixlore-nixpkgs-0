From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Thu, 11 Dec 2025 12:15:29 +0000
Message-ID: <469863.c3641647381@nixpkgs.nixlore.dev>
In-Reply-To: <469863@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#issuecomment-3641647381
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's link the new test in `postgresql.tests`, too:

https://github.com/NixOS/nixpkgs/blob/33d55935acef23f17ac265b75cb373c659ac60d8/pkgs/servers/sql/postgresql/generic.nix#L613-L621
