From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] statix: use molybdenumsoftware fork
Date: Sun, 03 May 2026 16:07:01 +0000
Message-ID: <516044.r4216513285@nixpkgs.nixlore.dev>
In-Reply-To: <516044@nixpkgs.nixlore.dev>
References: <516044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516044#pullrequestreview-4216513285
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Manually built and tested. Thanks!

Was wondering why the version check was removed and found the answer in https://github.com/molybdenumsoftware/statix/commit/dd6e004126587376bbf378abf7fc77c7732b4002:

> Even though some releases were made, no more are intended. Instead, this project is meant to be used from HEAD.

Reviewed-by: ThinkChaos <ThinkChaos@users.noreply.github.com>
