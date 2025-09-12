From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.140.1 -> 1.142.0
Date: Fri, 12 Sep 2025 20:34:54 +0000
Message-ID: <441343.c3286752360@nixpkgs.nixlore.dev>
In-Reply-To: <441343@nixpkgs.nixlore.dev>
References: <441343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441343#issuecomment-3286752360
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly I'd even be fine with leaving haskellPackages.gi-vips broken for a while because that's a library without users in Nixpkgs.

I went for that option and cherry-picked the commit from https://github.com/NixOS/nixpkgs/pull/429195.
