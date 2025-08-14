From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.69 -> 0.9.71
Date: Thu, 14 Aug 2025 11:13:38 +0000
Message-ID: <433153.r3120170268@nixpkgs.nixlore.dev>
In-Reply-To: <433153@nixpkgs.nixlore.dev>
References: <433153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433153#pullrequestreview-3120170268
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wanted to try the new Koreader sync feature with a [custom sync server](https://github.com/koreader/koreader-sync-server), but readest fails to connect with `Authorization failed with status: 500`. I'm also observing the same result with the release AppImage, so this is likely an issue with readest itself.

Aside from this, everything looks good.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
