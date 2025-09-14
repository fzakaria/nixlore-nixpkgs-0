From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: add boot.bcachefs.package
Date: Sun, 14 Sep 2025 17:24:56 +0000
Message-ID: <442667.c3289706240@nixpkgs.nixlore.dev>
In-Reply-To: <442667@nixpkgs.nixlore.dev>
References: <442667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442667#issuecomment-3289706240
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am bit lost in all the debate about how bcachefs will be packaged from now on, but this feels like a reasonable option to add - I actually went looking for it yesterday (nixos 25.05 machine running kernel 6.16, the bcachefs tools in 25.05 couldn't 'find' the device I wanted to resize, was fixed in nixpkgs unstable.)
