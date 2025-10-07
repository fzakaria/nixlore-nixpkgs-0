From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Tue, 07 Oct 2025 18:51:08 +0000
Message-ID: <442965.r3311464188@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#pullrequestreview-3311464188
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Doing a build on `nixosTests.teleport` (uses Go 1.24) and `tailscale` (uses Go 1.25) and `nixosTests.traefik` (uses some combo?!)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
