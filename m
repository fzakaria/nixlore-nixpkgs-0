From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Tue, 08 Dec 2026 16:21:49 +0000
Message-ID: <570514.c7523316758@nixpkgs.nixlore.dev>
In-Reply-To: <570514@nixpkgs.nixlore.dev>
References: <570514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570514#issuecomment-7523316758
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it, we should also fix #63201 problem, preferably via `lib.mkAfter`
