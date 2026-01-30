From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Fri, 30 Jan 2026 01:01:41 +0000
Message-ID: <483584.c3821206927@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3821206927
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So with [corngood@67dedc2](https://github.com/corngood/nixpkgs/commit/67dedc2):
>
> * pure dev shell: success 1/1
> * impure dev shell: fail 1/1
> * sandboxed build: sucess 2/2
> * non-sandboxed build: success 1/1
>
> Is anyone able to test that patch and see if they either get success or more interesting output?

@corngood yeah this built successfully for me.
