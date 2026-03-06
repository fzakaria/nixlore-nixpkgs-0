From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Fri, 06 Mar 2026 10:57:27 +0000
Message-ID: <458819.c4011044431@nixpkgs.nixlore.dev>
In-Reply-To: <458819@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#issuecomment-4011044431
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that use `nixfmt`? Simply running `nix fmt` made it try to  format the whole repo and then it crashed; I managed to `nixfmt pkgs/by-name/ud/udpipe1/package.nix ` though
