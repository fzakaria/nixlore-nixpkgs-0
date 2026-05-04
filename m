From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrent7z: remove
Date: Mon, 04 May 2026 20:42:18 +0000
Message-ID: <516566.c4374333678@nixpkgs.nixlore.dev>
In-Reply-To: <516566@nixpkgs.nixlore.dev>
References: <516566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516566#issuecomment-4374333678
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the quick reply! How and where do I add that?

I provided [the exact filename](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix) 👀 

Example:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L2045C1-L2045C16


When you add the throw there, amend this existing commit so it's all part of the same commit.

Also the commit format is a bit backwards, it should be `torrent7z: remove`
