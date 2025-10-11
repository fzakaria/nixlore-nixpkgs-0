From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud32.packages.apps.gpoddersync: init at 3.13.1
Date: Sat, 11 Oct 2025 21:59:15 +0000
Message-ID: <450804.r3327616121@nixpkgs.nixlore.dev>
In-Reply-To: <450804@nixpkgs.nixlore.dev>
References: <450804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450804#pullrequestreview-3327616121
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I manually built `nextcloud31Packages.apps` and `nextcloud32Packages.apps`.
Everything but hmr_enabler built successfully, see https://github.com/NixOS/nixpkgs/pull/435943#issuecomment-3393680204.
I also ran `nixosTests.nextcloud`.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
