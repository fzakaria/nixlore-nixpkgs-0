From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_5_4.perf: fix build with gcc14
Date: Mon, 21 Jul 2025 08:29:41 +0000
Message-ID: <426966.c3095719175@nixpkgs.nixlore.dev>
In-Reply-To: <426966@nixpkgs.nixlore.dev>
References: <426966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426966#issuecomment-3095719175
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should build it from linuxHeaders.src like the rest of the Linux userspace utilities.
