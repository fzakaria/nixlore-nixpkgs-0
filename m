From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Sat, 23 Aug 2025 03:40:48 +0000
Message-ID: <434327.c3216206324@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#issuecomment-3216206324
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld Sorry, I hadn't tested with Wayland enabled. It looks like this was fixed in v1.0.2 (https://github.com/freecad/freecad/issues/21903); could you please try again? It now launches for me with and without wayland on x86_64-linux (NixOS on WSL).
