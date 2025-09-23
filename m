From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix build by updating hash of patch
Date: Tue, 23 Sep 2025 20:15:27 +0000
Message-ID: <441875.c3325396427@nixpkgs.nixlore.dev>
In-Reply-To: <441875@nixpkgs.nixlore.dev>
References: <441875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441875#issuecomment-3325396427
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 1 package failed to build:

The `x86_64-linux` failure is unrelated to this PR, it's a broken test but should be fixed by https://github.com/NixOS/nixpkgs/pull/445632.
