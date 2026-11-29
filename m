From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: Make EFI_ZBOOT and rebuildImage work on riscv64
Date: Sun, 29 Nov 2026 18:37:09 +0000
Message-ID: <594828.r6104226394@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828#pullrequestreview-6104226394
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't say I understand every change, but it appears to fix the builds of the 5 listed kernels.
I'm just confused I didn't have an understandable error in my test without that PR, hope it's not a transient error due to my builder.

@liberodark, you're more knowledgeable than me on building the kernel for RISC-V, I'm leaving it to you to comment more and/or approve the PR.
Thanks a lot for this work @dramforever!
