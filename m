From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: pkgsCross.aarch64-multiplatform.mutter fails on x86_64-linux
Date: Fri, 22 May 2026 21:45:02 +0000
Message-ID: <510432.c4522898740@nixpkgs.nixlore.dev>
In-Reply-To: <510432@nixpkgs.nixlore.dev>
References: <510432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510432#issuecomment-4522898740
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix this in current master, but there are too many other errors before I even get to build mutter. For me cross compilation outside of a base system is just unfeasible for now.
