From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Thu, 07 May 2026 04:06:09 +0000
Message-ID: <504978.c4394094355@nixpkgs.nixlore.dev>
In-Reply-To: <504978@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#issuecomment-4394094355
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmmm the logs don't seem terribly descriptive, can you tell if these failures are related to the changes? it doesn't really seem like it to me. 
`/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 1407: patch: command not found` especially seems like it has nothing to do with us
