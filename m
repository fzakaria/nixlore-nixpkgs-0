From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Fri, 24 Apr 2026 16:56:52 +0000
Message-ID: <506793.rc3139176318@nixpkgs.nixlore.dev>
In-Reply-To: <506793.rc3036242842@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.rc3036242842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3139176318
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix

Yes, I removed this comment
