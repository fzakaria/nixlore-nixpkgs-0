From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: enable __structuredAttrs + strictDeps, cleanup
Date: Fri, 17 Jul 2026 13:07:55 +0000
Message-ID: <540340.rc3603367155@nixpkgs.nixlore.dev>
In-Reply-To: <540340.rc3562301198@nixpkgs.nixlore.dev>
References: <540340@nixpkgs.nixlore.dev> <540340.rc3562301198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540340#discussion_r3603367155
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix

This is a nit, and I'm not convinced it's actually an improvement over a standard cp.
