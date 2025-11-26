From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-vpn-local-agent: fix wheel build script for all architectures
Date: Wed, 26 Nov 2025 21:02:56 +0000
Message-ID: <465370.c3583208380@nixpkgs.nixlore.dev>
In-Reply-To: <465370@nixpkgs.nixlore.dev>
References: <465370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465370#issuecomment-3583208380
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This need to be validated on aarch64, since I don't have one at hand to test... For now, the fix is still working for x86-64 architectures.

This issue intends to resolve issue #465173.
