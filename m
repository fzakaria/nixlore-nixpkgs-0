From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.52 -> 0.5.0
Date: Wed, 26 Nov 2025 12:40:20 +0000
Message-ID: <462777.c3581149290@nixpkgs.nixlore.dev>
In-Reply-To: <462777@nixpkgs.nixlore.dev>
References: <462777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462777#issuecomment-3581149290
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix and Lix builds are broken with the 0.5 version.

See https://github.com/NixOS/nix/issues/14628 and https://git.lix.systems/lix-project/lix/issues/1051

I suggest we revert as I see no other quick path to a working system.
