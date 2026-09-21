From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 0-unstable-2026-07-23 -> 0-unstable-2026-08-14
Date: Mon, 21 Sep 2026 22:43:07 +0000
Message-ID: <564454.r5272536530@nixpkgs.nixlore.dev>
In-Reply-To: <564454@nixpkgs.nixlore.dev>
References: <564454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564454#pullrequestreview-5272536530
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A python3Packages.home-assistant-chip-wheels --system x86_64-linux
/nix/store/9w1ys83sw5wpcmrwxylflygf2vyswv3l-home-assistant-chip-wheels-2025.7.0
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
