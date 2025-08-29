From: "cootshk" <cootshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.15.1 -> 0.17.0
Date: Fri, 29 Aug 2025 04:23:03 +0000
Message-ID: <438110.c3235671232@nixpkgs.nixlore.dev>
In-Reply-To: <438110@nixpkgs.nixlore.dev>
References: <438110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438110#issuecomment-3235671232
X-GitHub-Login: cootshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the darwin tests:
@ofborg eval
@ofborg build lux-cli lua51Packages.lux-lua lua52Packages.lux-lua lua53Packages.lux-lua lua54Packages.lux-lua
