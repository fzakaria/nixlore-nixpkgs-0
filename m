From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tyrolienne: 1.2.0 -> 1.2.2
Date: Wed, 03 Jun 2026 10:08:01 +0000
Message-ID: <519132.c4611219454@nixpkgs.nixlore.dev>
In-Reply-To: <519132@nixpkgs.nixlore.dev>
References: <519132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519132#issuecomment-4611219454
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, crap, good catch. I merged a bit hastily, should've run nixpkgs-review...

@vcunat Do you think it's still worth reverting since 25.11 is already deprecated? As far as I know it builds (and works) on 26.05 and unstable
