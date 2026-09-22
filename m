From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa: Error no decoder found for audio/mp4a-latm
Date: Tue, 22 Sep 2026 16:09:32 +0000
Message-ID: <505426.c5779856380@nixpkgs.nixlore.dev>
In-Reply-To: <505426@nixpkgs.nixlore.dev>
References: <505426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505426#issuecomment-5779856380
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this will help:
> 
>     * [firefoxpwa: fix DRM #550150](https://github.com/NixOS/nixpkgs/pull/550150)

I can confirm that Amazon Prime works with this merged fix. I no longer need a custom firefox package.
