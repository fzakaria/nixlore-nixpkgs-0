From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Sun, 24 May 2026 15:11:10 +0000
Message-ID: <523534.c4529111117@nixpkgs.nixlore.dev>
In-Reply-To: <523534@nixpkgs.nixlore.dev>
References: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534#issuecomment-4529111117
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `scx_lavd` and `scx_bpfland`, they both work on the current `nixos-unstable` (2991645) with linux `7.0.9`. Can you confirm the same so we can know if it's a regression with `7.0.10`?

Also, please ping the relevant maintainers when opening an issue.

CC @JohnRTitor
