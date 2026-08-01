From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: 1.0.35.0 -> 1.0.37.0
Date: Sat, 01 Aug 2026 23:23:02 +0000
Message-ID: <544856.c5153967125@nixpkgs.nixlore.dev>
In-Reply-To: <544856@nixpkgs.nixlore.dev>
References: <544856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544856#issuecomment-5153967125
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Caution
> 
> A test defined in `passthru.tests` did not pass.

I don't know what this is referring to. `nix-build -A immichframe.passthru.tests` passes for me locally.

I have deployed this to my immichframe instance, and things work!
