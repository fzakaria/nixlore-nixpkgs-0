From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equibop: fix EROFS when settings.json is a Nix store symlink & Disable speech-dispatcher by default to avoid SIGTRAP
Date: Wed, 04 Feb 2026 18:09:05 +0000
Message-ID: <486823.c3848955690@nixpkgs.nixlore.dev>
In-Reply-To: <486823@nixpkgs.nixlore.dev>
References: <486823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486823#issuecomment-3848955690
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is better off as a wrapper you maintain within your nix config.
