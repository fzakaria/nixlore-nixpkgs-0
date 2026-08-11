From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty: Command injection into the child shell via chained @kitty-echo + @kitty-ssh DCS escape sequences
Date: Tue, 11 Aug 2026 08:41:13 +0000
Message-ID: <551405.c5250922323@nixpkgs.nixlore.dev>
In-Reply-To: <551405@nixpkgs.nixlore.dev>
References: <551405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551405#issuecomment-5250922323
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I get it right this is fixed in `0.48.2` so it only needs to be backported to nixos stable.
