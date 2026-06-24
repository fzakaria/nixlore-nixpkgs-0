From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 152.0.1-2 -> 152.0.2-1
Date: Wed, 24 Jun 2026 17:31:36 +0000
Message-ID: <535019.c4791981343@nixpkgs.nixlore.dev>
In-Reply-To: <535019@nixpkgs.nixlore.dev>
References: <535019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535019#issuecomment-4791981343
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b95123f8c2d873b46c18ccd36e2f70f3cf020292/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix#L40

Please remove this line. It has been removed upstream with https://codeberg.org/librewolf/source/commit/2cb4e09d1160879aad57cf717425dc2bef09cc41. It's very likely going to fix the failure.
