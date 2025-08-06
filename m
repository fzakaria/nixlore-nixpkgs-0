From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Wed, 06 Aug 2025 14:14:15 +0000
Message-ID: <428118.c3160357207@nixpkgs.nixlore.dev>
In-Reply-To: <428118@nixpkgs.nixlore.dev>
References: <428118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428118#issuecomment-3160357207
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error "FAILED unresolved symbol filp_close" [already broke kernel 5.10 before](https://github.com/NixOS/nixpkgs/issues/403985).
