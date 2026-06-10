From: "sgsunder" <sgsunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 67.2 -> 69.2
Date: Wed, 10 Jun 2026 02:55:44 +0000
Message-ID: <523506.c4666017430@nixpkgs.nixlore.dev>
In-Reply-To: <523506@nixpkgs.nixlore.dev>
References: <523506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523506#issuecomment-4666017430
X-GitHub-Login: sgsunder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated!

My personal testing: The only thing I noticed was that dconf's menu-layout parameter now requires all lowercase inputs, so that might require a small tweak if you had it set up already with home manager. Other than that, works good.
