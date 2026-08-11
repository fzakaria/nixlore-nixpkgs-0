From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Tue, 11 Aug 2026 15:00:26 +0000
Message-ID: <548837.rc3759104150@nixpkgs.nixlore.dev>
In-Reply-To: <548837@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3759104150
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstorytime/listen-flags.patch b/pkgs/by-name/ss/sstorytime/listen-flags.patch
> @@ -0,0 +1,94 @@
> +diff --git a/cmd/server/http_server.go b/cmd/server/http_server.go

This is essentially https://github.com/markburgess/SSTorytime/pull/66

I am going to drop it when merged
