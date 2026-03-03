From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.mes: convert sources from Nix to JSON
Date: Tue, 03 Mar 2026 09:21:40 +0000
Message-ID: <496148.rc2877080300@nixpkgs.nixlore.dev>
In-Reply-To: <496148.patch.33a22fc16b2c@nixpkgs.nixlore.dev>
References: <496148@nixpkgs.nixlore.dev> <496148.patch.33a22fc16b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496148#discussion_r2877080300
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix

I this code was hot in the profiles since it iterates over all sources.
