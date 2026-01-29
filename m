From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (--gpus all) broken on NixOS 25.11 and master
Date: Thu, 29 Jan 2026 22:02:02 +0000
Message-ID: <467809.c3820658805@nixpkgs.nixlore.dev>
In-Reply-To: <467809@nixpkgs.nixlore.dev>
References: <467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467809#issuecomment-3820658805
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably should fix this in 25.11, since it's supposed to be stable. We could keep the broken version in master and continue testing there, though.

+1 @talyz.

> @ocharles Sure! I'll try to push the reverts as a pr tomorrow.

I'll wait for that PR against the 25.11 branch, otherwise I can open it myself if you don't find the time. Thanks!
