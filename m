From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Wed, 10 Dec 2025 11:35:51 +0000
Message-ID: <469437.rc2606313363@nixpkgs.nixlore.dev>
In-Reply-To: <469437.rc2606305675@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.rc2606305675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2606313363
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh

If that needs to be done in a separate pr after this one, it can.
