From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 21:22:51 +0000
Message-ID: <524984.rc3313922520@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3313665016@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3313665016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313922520
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/compact-bar-indexed.nix b/pkgs/by-name/ze/zellij/plugins/rust/compact-bar-indexed.nix

> Maybe we could look into writing two wrappers for this plugin

That's an interesting idea, and I will definitely implement it. But in a different PR, it's a bit out of scope for this one and tricky to implement. For now, I can either keep it as is or remove plugins temporarily
