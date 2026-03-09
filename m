From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] zammad: 6.5.2 -> 7.0.0
Date: Mon, 09 Mar 2026 12:59:11 +0000
Message-ID: <497766.rc2905276299@nixpkgs.nixlore.dev>
In-Reply-To: <497766.rc2902991891@nixpkgs.nixlore.dev>
References: <497766@nixpkgs.nixlore.dev> <497766.rc2902991891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497766#discussion_r2905276299
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix

You get them either way as long as you don't also fix master to ruby_3_4.
