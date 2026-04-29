From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: 1.3 -> 1.6
Date: Wed, 29 Apr 2026 03:00:12 +0000
Message-ID: <488370.c4340521742@nixpkgs.nixlore.dev>
In-Reply-To: <488370@nixpkgs.nixlore.dev>
References: <488370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488370#issuecomment-4340521742
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Kreevoz and @arawup, I've included an update for 1.5 -> 1.6

Linking export templates was something that already was necessary with godot3 (material-maker 1.3), and I originally removed in this PR, seems to have become required once again.

Let me know if I should squash both updates into a single commit.
