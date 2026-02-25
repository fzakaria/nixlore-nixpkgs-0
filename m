From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: update
Date: Wed, 25 Feb 2026 10:57:16 +0000
Message-ID: <493933.rc2852320512@nixpkgs.nixlore.dev>
In-Reply-To: <493933.patch.0f72f44466a0@nixpkgs.nixlore.dev>
References: <493933@nixpkgs.nixlore.dev> <493933.patch.0f72f44466a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493933#discussion_r2852320512
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/32.json b/pkgs/servers/nextcloud/packages/32.json
> @@ -180,21 +180,21 @@
> [...]
>      ]
>    },
>    "music": {
> -    "hash": "sha256-XxrpVge6T3vP9aAj9ZpxEaQMRvKYkTSt2fEREudbt2U=",
> -    "url": "https://github.com/owncloud/music/releases/download/v2.5.1/music_2.5.1_for_nextcloud.tar.gz",
> -    "version": "2.5.1",
> +    "hash": "sha256-n1HsKmkXL8YSQywGlt3f9lqSDBYcxi3VWO8K9b0PZqY=",
> +    "url": "https://github.com/nc-music/music/releases/download/v3.0.0/nc-music-3.0.0.tar.gz",

Looked suspicious, but seems alright: https://github.com/owncloud/music/issues/1281
