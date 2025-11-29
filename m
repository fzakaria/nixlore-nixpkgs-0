From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: provide GIT_HASH at compile time for codegen in 1.3.0
Date: Sat, 29 Nov 2025 17:16:30 +0000
Message-ID: <435103.c3591814475@nixpkgs.nixlore.dev>
In-Reply-To: <435103@nixpkgs.nixlore.dev>
References: <435103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435103#issuecomment-3591814475
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this since it has been addressed in #465769 which utilizes the SPACETIMEDB_NIX_BUILD_GIT_COMMIT env var that upstream added for nix builds.
