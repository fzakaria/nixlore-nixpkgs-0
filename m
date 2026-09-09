From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] geekbench_7: init at 7.0.0
Date: Wed, 09 Sep 2026 18:39:31 +0000
Message-ID: <558040.c5606916654@nixpkgs.nixlore.dev>
In-Reply-To: <558040@nixpkgs.nixlore.dev>
References: <558040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558040#issuecomment-5606916654
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it does not make sense to backport this because it would break the `geekbench` package, so people relying on v6 would need to manually switch to it
