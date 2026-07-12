From: "dmizelle" <dmizelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lima: 2.1.4 (aarch64-darwin) Fails to Build on Tahoe 26.2
Date: Sun, 12 Jul 2026 15:54:46 +0000
Message-ID: <540426.c4951812844@nixpkgs.nixlore.dev>
In-Reply-To: <540426@nixpkgs.nixlore.dev>
References: <540426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540426#issuecomment-4951812844
X-GitHub-Login: dmizelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie 

>In the future please make sure to follow the issue template, which is designed to help our volunteer maintainer team diagnose and resolve issues as efficiently as possible.

Apologies, I was a little bit sleepy and I think was in a bit of a rush. I'll pay a bit more attention next time.

>In particular, please rename this issue like so: Build failure: lima (or I often do something like Build failure: lima (aarch64-darwin)

Done.

>Additionally, the issue template would have prompted you to include the important context that this failure is reproducible on hydra: https://hydra.nixos.org/build/336935387. This lets others know that it's not just a local configuration problem (a "you" problem). You can find this build by searching the relevant jobs on hydra, e.g. https://hydra.nixos.org/job/nixpkgs/unstable/lima.aarch64-darwin/all.

Good to know, I'm a little new at navigating hydra and that very much makes sense. Thanks for the tip.

Also, thanks a ton for the pointers on the sandbox stuff.
