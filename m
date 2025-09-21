From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: drop
Date: Sun, 21 Sep 2025 04:34:56 +0000
Message-ID: <444850.c3315493748@nixpkgs.nixlore.dev>
In-Reply-To: <444850@nixpkgs.nixlore.dev>
References: <444850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444850#issuecomment-3315493748
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered I had thought from https://github.com/NixOS/nixpkgs/pull/221095#issuecomment-1467518642 that this package doesn't run, even without the update. I have no good way of testing this (I'm on WSL), but when I tried to run it pre-update it segfaulted (after a X11 error, so possibly a WSL thing). Does it run well for you pre-update locally?
