From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfstools: drop
Date: Fri, 27 Feb 2026 10:44:21 +0000
Message-ID: <494601.c3972154100@nixpkgs.nixlore.dev>
In-Reply-To: <494601@nixpkgs.nixlore.dev>
References: <494601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494601#issuecomment-3972154100
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, if you run `./maintainers/scripts/haskell/regenerate-hackage-packages.nix --fast` on your branch, it should be fine.

I tried running it without `--fast` and there were unrelated changes to the file. It's not nice that the script doesn't give a reproducible output.
