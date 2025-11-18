From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Disable AltiVec optimisations on non-ppc64le
Date: Tue, 18 Nov 2025 09:03:55 +0000
Message-ID: <462734.r3476324275@nixpkgs.nixlore.dev>
In-Reply-To: <462734@nixpkgs.nixlore.dev>
References: <462734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462734#pullrequestreview-3476324275
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't really have any way to test this, but if this is what you need to get it working then sure.
It might make sense to report the test fails upstream though, chances are you are the first person actually running ppc in a long while.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
