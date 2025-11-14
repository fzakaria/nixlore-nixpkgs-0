From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: bwrap bind /etc/nixos/ and /etc/xdg/
Date: Fri, 14 Nov 2025 09:00:07 +0000
Message-ID: <457891.c3531676939@nixpkgs.nixlore.dev>
In-Reply-To: <457891@nixpkgs.nixlore.dev>
References: <457891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457891#issuecomment-3531676939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the correct solution would be adding entries here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L92
