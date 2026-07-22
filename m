From: "mslxl" <mslxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subminer: init at 0.19.6
Date: Wed, 22 Jul 2026 18:28:51 +0000
Message-ID: <544228.rc3632786382@nixpkgs.nixlore.dev>
In-Reply-To: <544228.rc3623093612@nixpkgs.nixlore.dev>
References: <544228@nixpkgs.nixlore.dev> <544228.rc3623093612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544228#discussion_r3632786382
X-GitHub-Login: mslxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subminer/subminer.desktop b/pkgs/by-name/su/subminer/subminer.desktop

done. The desktop item has been switched to `makeDesktopItem` on Linux and `desktopToDarwinBundle` on MacOS.
