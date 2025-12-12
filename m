From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 09:23:56 +0000
Message-ID: <469950.rc2613522485@nixpkgs.nixlore.dev>
In-Reply-To: <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613522485
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix

What exactly is making this `$storePath` variable more useful?
