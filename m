From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 03:08:51 +0000
Message-ID: <437723.c3471127874@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3471127874
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I don't really care any more, sorry for any trouble this caused. In particular I should have been more careful with the changes to `config`.

@SomeoneSerge you have my blessing to revert or change whatever you see fit. I see fundamental issues with the way several things are architected in Nixpkgs and have been carrying out the fool's errand of trying to fix them in a localized manner to avoid the absurd cost of addressing the root problem. I apologize for the work that created for you.
