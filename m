From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Sat, 11 Apr 2026 02:12:18 +0000
Message-ID: <426828.c4227802656@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-4227802656
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stale pr? I would love to have this, even it its would do IFD, but as idea, would it be better to implement this at the `builtins` level? As a nix function like `toJSON`, it would offer the same benefits as the rust implementation of this as well as be incredibly fast.
