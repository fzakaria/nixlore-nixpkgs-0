From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: treesitter version mismatch
Date: Sun, 26 Apr 2026 12:18:34 +0000
Message-ID: <513404.c4322005453@nixpkgs.nixlore.dev>
In-Reply-To: <513404@nixpkgs.nixlore.dev>
References: <513404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513404#issuecomment-4322005453
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/513084, which hasn't yet reached the `nixos-unstable` channel, seems to fix the issue for me. I checked by using `python-ts-mode` and observing syntax highlighting.
