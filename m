From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: Disable -Werror during build
Date: Thu, 20 Nov 2025 07:07:42 +0000
Message-ID: <461645.c3556258770@nixpkgs.nixlore.dev>
In-Reply-To: <461645@nixpkgs.nixlore.dev>
References: <461645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461645#issuecomment-3556258770
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Closing in favor of:
> 
>     * [swt: 4.34 -> 4.38M3 #462225](https://github.com/NixOS/nixpkgs/pull/462225)
> 
> 
> or:
> 
>     * [swt: 4.34 -> 4.38M3 #462254](https://github.com/NixOS/nixpkgs/pull/462254)

As swt upgrades cause problems with programs, we might need this temporary fix to disable -Werror

https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3555112020
