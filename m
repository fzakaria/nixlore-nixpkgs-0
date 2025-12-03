From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: crashes in libgallium on aarch64-linux
Date: Wed, 03 Dec 2025 15:10:31 +0000
Message-ID: <466417.c3607329603@nixpkgs.nixlore.dev>
In-Reply-To: <466417@nixpkgs.nixlore.dev>
References: <466417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466417#issuecomment-3607329603
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just revert mesa now? It's known to be breaking things on multiple platforms with no fix available.
