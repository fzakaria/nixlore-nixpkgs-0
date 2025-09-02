From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Tue, 02 Sep 2025 12:32:14 +0000
Message-ID: <429117.c3245129192@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3245129192
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After discussing with @GaetanLepage we decided to merge.
> 
> Flashinfer is broken with cuda and thus breaks vllm.
> 
> But vllm was marked as broken on master anyway. Since this PR is net improvement.

It was unmarked as broken. Breakage on unstable!
