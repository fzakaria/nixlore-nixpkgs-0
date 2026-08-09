From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taffybar: simplify callPackage arguments and migrate to by-name
Date: Sun, 09 Aug 2026 12:39:01 +0000
Message-ID: <540104.c5231563841@nixpkgs.nixlore.dev>
In-Reply-To: <540104@nixpkgs.nixlore.dev>
References: <540104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540104#issuecomment-5231563841
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks [some downstream configs](https://github.com/Profpatsch/vuizvui/blob/755640ca479a0a0ac62fdb446f2882c1aeeb5116/machines/profpatsch/pkgs.nix#L26-L38), so probably no-go?
