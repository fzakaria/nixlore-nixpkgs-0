From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: load pkcs8_key_parser kernel module
Date: Sun, 08 Nov 2026 15:32:36 +0000
Message-ID: <564146.c6723402355@nixpkgs.nixlore.dev>
In-Reply-To: <564146@nixpkgs.nixlore.dev>
References: <564146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564146#issuecomment-6723402355
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really needs to be merged. While it is easy enough to work around once identified (which is probably why committers haven't bothered merging it), the error message is so opaque that it can take a really long time for affected users to find/debug it. I hope that somebody with a commit bit can prioritize this.
