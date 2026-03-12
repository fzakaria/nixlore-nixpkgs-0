From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telethon: drop patches
Date: Thu, 12 Mar 2026 15:57:48 +0000
Message-ID: <495032.c4047913760@nixpkgs.nixlore.dev>
In-Reply-To: <495032@nixpkgs.nixlore.dev>
References: <495032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495032#issuecomment-4047913760
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the patches somewhere used in tree?

Just grepped for `telethon` and couldn't find anything overriding the version, so I removed all patches.
