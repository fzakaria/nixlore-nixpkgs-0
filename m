From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.dupes: init at 0-unstable-2025-10-16
Date: Sun, 19 Oct 2025 17:24:22 +0000
Message-ID: <452876.rc2443407456@nixpkgs.nixlore.dev>
In-Reply-To: <452876.patch.66595d469ee9@nixpkgs.nixlore.dev>
References: <452876@nixpkgs.nixlore.dev> <452876.patch.66595d469ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452876#discussion_r2443407456
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/dupes/default.nix b/pkgs/by-name/ya/yazi/plugins/dupes/default.nix

ah, forgot one thing: you must initiate this plugin in `yazi/plugins/default.nix`
