From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmdstan: 2.36.0 -> 2.37.0
Date: Fri, 26 Sep 2025 21:24:25 +0000
Message-ID: <439670.c3340561988@nixpkgs.nixlore.dev>
In-Reply-To: <439670@nixpkgs.nixlore.dev>
References: <439670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439670#issuecomment-3340561988
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/stan-dev/cmdstanpy/issues/811 is a bit stale, so there's still no new cmdstanpy release. If the situation persists, I'll probably propose a bump to the unstable one ~after branch-off~ (update: bumped anyway to fix build with Clang, see https://hydra.nixos.org/job/nixpkgs/trunk/cmdstan.aarch64-darwin)...
