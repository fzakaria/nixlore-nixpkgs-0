From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: pkgsCross.aarch64-multiplatform.mutter fails on x86_64-linux
Date: Wed, 15 Apr 2026 22:59:07 +0000
Message-ID: <510432.c4256241324@nixpkgs.nixlore.dev>
In-Reply-To: <510432@nixpkgs.nixlore.dev>
References: <510432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510432#issuecomment-4256241324
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is due to https://github.com/NixOS/nixpkgs/issues/211340. You open to making a PR with your suggested workaround, if that fixes this?
