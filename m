From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] tor-browser: 14.5.5 -> 14.5.6
Date: Wed, 20 Aug 2025 19:13:28 +0000
Message-ID: <435323.c3207721534@nixpkgs.nixlore.dev>
In-Reply-To: <435323@nixpkgs.nixlore.dev>
References: <435323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435323#issuecomment-3207721534
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff seems acceptable. Nothing substantial actually changed, just switching to `with lib;` syntax in the newer commit.
