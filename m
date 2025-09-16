From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code-bin: init at 0.0.12
Date: Tue, 16 Sep 2025 10:36:34 +0000
Message-ID: <442843.rc2351909782@nixpkgs.nixlore.dev>
In-Reply-To: <442843.rc2349954772@nixpkgs.nixlore.dev>
References: <442843@nixpkgs.nixlore.dev> <442843.rc2349954772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442843#discussion_r2351909782
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code-bin/package.nix b/pkgs/by-name/qw/qwen-code-bin/package.nix

Since there is already a source-built `qwen-code` in `nixpkgs`, I used the name `qwen-code-bin` for this package in order to avoid confusion with the existing derivation and to stay consistent with naming conventions such as `firefox` / `firefox-bin`.
