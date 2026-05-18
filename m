From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.librt: fix cross compilation
Date: Mon, 18 May 2026 16:24:40 +0000
Message-ID: <521604.c4479667572@nixpkgs.nixlore.dev>
In-Reply-To: <521604@nixpkgs.nixlore.dev>
References: <521604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521604#issuecomment-4479667572
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could go directly into master with a cross check if needed, but I generally prefer not to use those. It builds cross for me for aarch64-linux and x86_64-freebsd.
