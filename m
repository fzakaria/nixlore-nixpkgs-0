From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: electron_41 -> electron_43; redisinsight: 3.6.0 -> 3.8.0
Date: Sat, 22 Aug 2026 20:31:52 +0000
Message-ID: <555140.c5382455191@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140#issuecomment-5382455191
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to look at the `3.8.0` tag, not master. `3.8.0` is still on `41`.
https://github.com/redis/RedisInsight/blob/bdbb6eca1fcca1bb8a79ac28dc26a7a27fa30541/package.json#L179

I'm currently looking into switching the package away from yarn to npm.
