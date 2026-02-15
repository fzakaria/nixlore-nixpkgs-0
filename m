From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Fix wrong freetype getting linked in cross
Date: Sun, 15 Feb 2026 10:35:26 +0000
Message-ID: <490128.c3904193051@nixpkgs.nixlore.dev>
In-Reply-To: <490128@nixpkgs.nixlore.dev>
References: <490128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490128#issuecomment-3904193051
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah, I was trying to be smart with `$(PKG_CONFIG_FOR_BUILD)` instead of just `pkg-config`. Hang on…
