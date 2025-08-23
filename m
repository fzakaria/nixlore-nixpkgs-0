From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sesh: fixes version command
Date: Sat, 23 Aug 2025 01:48:30 +0000
Message-ID: <431945.c3216096468@nixpkgs.nixlore.dev>
In-Reply-To: <431945@nixpkgs.nixlore.dev>
References: <431945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431945#issuecomment-3216096468
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM now, just one little nitpick: the commit message of your commit that actually fixes the problem says `sesh: update version to make sesh --version print out correct info` but you don't really "update" anything :D

It should rather be something like "specify version for go" or something like that idk :D
