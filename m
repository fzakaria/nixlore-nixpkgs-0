From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Thu, 17 Sep 2026 06:45:36 +0000
Message-ID: <516877.c5710202031@nixpkgs.nixlore.dev>
In-Reply-To: <516877@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#issuecomment-5710202031
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the patch. would an update to the gd library itself fix the issue? the latest stable version is ages old but recent upstream commits switched to cmake which would improve cross compilation support in gd itself
