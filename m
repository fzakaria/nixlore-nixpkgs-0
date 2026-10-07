From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] contour: 0.6.3.8249 -> 0.7.0.8982, libunicode: 0.9.0 -> 0.9.3
Date: Wed, 07 Oct 2026 03:10:51 +0000
Message-ID: <569719.c6030107208@nixpkgs.nixlore.dev>
In-Reply-To: <569719@nixpkgs.nixlore.dev>
References: <569719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569719#issuecomment-6030107208
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick context: I opened contour-terminal/contour/pull/2120 to improve contour's macOS compatibility. The package doesn't build on aarch64-darwin yet, but it should once the PR is merged.

So should I write a patch to get it running for now and remove it after the PR is merged upstream, or just leave the PR as is for now?
