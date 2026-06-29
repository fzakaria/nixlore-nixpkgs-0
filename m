From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix riscv64-linux build
Date: Mon, 29 Jun 2026 14:41:55 +0000
Message-ID: <536619.c4833801281@nixpkgs.nixlore.dev>
In-Reply-To: <536619@nixpkgs.nixlore.dev>
References: <536619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536619#issuecomment-4833801281
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you do a little more root-causing on why this is? Is there an upstream issue?

Hi,

I'm actually looking into this right now; I'm not sure the issue lies with upstream.
But I hope Tristan will also have time to provide some feedback on his end.
I've observed this behavior with qemu.
Unfortunately, it takes several hours to attempt to reproduce the issue.
I have reproduced it four times using qemu.
I am currently working with riscv64 hardware.

Best Regards
