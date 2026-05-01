From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Fri, 01 May 2026 19:06:12 +0000
Message-ID: <513339.c4361106814@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#issuecomment-4361106814
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably replace the `nix-heuristic-gc` broken-marking with a bump to 0.7.4 now (thanks to @xokdvium)

(and why does the backport label keep getting added?)
