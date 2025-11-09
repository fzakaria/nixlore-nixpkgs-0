From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrgb: bump mbedtls, build with Qt 6
Date: Sun, 09 Nov 2025 20:09:25 +0000
Message-ID: <450962.c3508794709@nixpkgs.nixlore.dev>
In-Reply-To: <450962@nixpkgs.nixlore.dev>
References: <450962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450962#issuecomment-3508794709
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openrgb is currently uninstallable in 25.05 because #450688 got backported and marked mbedls-2.28.10 as insecure. Should this also get a `backport release-25.05` label?
