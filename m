From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uradvd: wrong pname is exported in packages.json.br
Date: Sat, 27 Sep 2025 14:23:08 +0000
Message-ID: <446641.c3341802841@nixpkgs.nixlore.dev>
In-Reply-To: <446641@nixpkgs.nixlore.dev>
References: <446641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446641#issuecomment-3341802841
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this generates the `packages.json`?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/make-tarball.nix#L47-L51
