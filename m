From: "willnode" <willnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Wed, 30 Sep 2026 07:45:09 +0000
Message-ID: <475237.c5906598844@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#issuecomment-5906598844
X-GitHub-Login: willnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sooner or later it will ready for upstream. There are couple of blocker here and there, including support to completely use LLVM stack (compiler-rt/libc++). It also frees the need to host unofficial build.
