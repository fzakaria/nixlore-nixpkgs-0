From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] pixi-pack: 0.6.2 -> 0.7.4
Date: Sat, 25 Oct 2025 18:38:38 +0000
Message-ID: <455591.c3447076606@nixpkgs.nixlore.dev>
In-Reply-To: <455591@nixpkgs.nixlore.dev>
References: <455591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455591#issuecomment-3447076606
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.88 exists on stable, it's just not the default. Let's see if this works.

(Cherry-pick check will fail due to this.)
