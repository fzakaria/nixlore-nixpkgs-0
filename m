From: "skwig" <skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens-bin: 1.10.1 -> 1.10.2
Date: Wed, 01 Jul 2026 21:44:45 +0000
Message-ID: <536509.c4860282019@nixpkgs.nixlore.dev>
In-Reply-To: <536509@nixpkgs.nixlore.dev>
References: <536509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536509#issuecomment-4860282019
X-GitHub-Login: skwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 a `-bin` suffix was added based on a suggestion on the intial PR to differentiate from a future potential `fromSource` version of freelens.

I went ahead and created a PR https://github.com/NixOS/nixpkgs/pull/537587 for such a package, so this `-bin` suffix can get sunset.
