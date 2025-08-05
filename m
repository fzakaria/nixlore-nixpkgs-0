From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybird: 0-unstable-2025-06-27 -> 0-unstable-2025-08-04
Date: Tue, 05 Aug 2025 03:25:54 +0000
Message-ID: <430990.c3153140754@nixpkgs.nixlore.dev>
In-Reply-To: <430990@nixpkgs.nixlore.dev>
References: <430990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430990#issuecomment-3153140754
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get rid of `makeDesktopItem`, and the icon copying in `postInstall`? (after https://github.com/LadybirdBrowser/ladybird/commit/204e787131f0734ff221493608fe11bf214b61c1)
