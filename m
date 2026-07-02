From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handy: 0.8.3 -> 0.9.0; add faukah to maintainers
Date: Thu, 02 Jul 2026 13:52:31 +0000
Message-ID: <537725.c4866487650@nixpkgs.nixlore.dev>
In-Reply-To: <537725@nixpkgs.nixlore.dev>
References: <537725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537725#issuecomment-4866487650
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not work quite well on binfmt(cross-?) compilation. But hydra is using actual aarch64-linux than x86_64-linux emulating aarch64-linux so it's not a problem.
> 
> Second review [(earlier comment)](https://github.com/NixOS/nixpkgs/pull/537725#issuecomment-4865338094) I ran on actual aarch64-linux and third review [(earlier comment)](https://github.com/NixOS/nixpkgs/pull/537725#issuecomment-4865343953) I ran on x86_64-linux.

Yup, CC failed for me as well. Since native aarch64 hardware seems to work, we should be good though.
