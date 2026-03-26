From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-https: init at 0-unstable-2025-02-28
Date: Thu, 26 Mar 2026 16:34:55 +0000
Message-ID: <503542.r4015692402@nixpkgs.nixlore.dev>
In-Reply-To: <503542@nixpkgs.nixlore.dev>
References: <503542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503542#pullrequestreview-4015692402
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while the package looks ok, for now its sole consumer would be https://github.com/NixOS/nixpkgs/pull/503561#pullrequestreview-4015684658 , which I am not excited to see in nixpkgs (game is fun though via the online version).

In absence of consumer, there is little point to merge this
