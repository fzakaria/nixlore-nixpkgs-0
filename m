From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Vscode extensions
Date: Mon, 29 Jun 2026 20:49:37 +0000
Message-ID: <536690.c4836891643@nixpkgs.nixlore.dev>
In-Reply-To: <536690@nixpkgs.nixlore.dev>
References: <536690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536690#issuecomment-4836891643
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Packages does not meet [Nixpkgs guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). I recommend adding the packages to your NUR, or adding a `default.nix` file to the upstream repo (or both!).

Most of these have dead upstreams, and very little usage.
