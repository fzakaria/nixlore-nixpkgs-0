From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: disable optional features per default as they are experimental
Date: Sat, 13 Dec 2025 18:37:16 +0000
Message-ID: <470490.c3649695674@nixpkgs.nixlore.dev>
In-Reply-To: <470490@nixpkgs.nixlore.dev>
References: <470490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470490#issuecomment-3649695674
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best course of action would be to remove the lines 93 to 97 (pre-branch file, or the one on the left) adding all those non-default features 

https://github.com/NixOS/nixpkgs/pull/470490/files#diff-7f7da5a84d040956de00ad22fc6454a599f77d0b1af42aac3465523bd193d063R37-R99
