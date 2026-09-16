From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 3.12.4 -> 3.13
Date: Wed, 16 Sep 2026 20:28:15 +0000
Message-ID: <563945.r5227961238@nixpkgs.nixlore.dev>
In-Reply-To: <563945@nixpkgs.nixlore.dev>
References: <563945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563945#pullrequestreview-5227961238
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested the binary and upstream changes look good.
They bundled a noto font which is not big (620k), we have the option to use this font from nixpkgs instead, but it's probably simpler to keep it bundled.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
