From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.7 -> 9.8
Date: Thu, 30 Oct 2025 12:55:43 +0000
Message-ID: <445644.c3467852989@nixpkgs.nixlore.dev>
In-Reply-To: <445644@nixpkgs.nixlore.dev>
References: <445644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445644#issuecomment-3467852989
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any coreutils-9.8 release should include this patch to fix a bad regression in tail(1)
https://github.com/coreutils/coreutils/commit/914972e80dbf82aac9ffe3ff1f67f1028e1a788b
