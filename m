From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 21 Sep 2025 00:02:23 +0000
Message-ID: <440950.c3315376392@nixpkgs.nixlore.dev>
In-Reply-To: <440950@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#issuecomment-3315376392
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/fxgf95rw2b2x770b3s99yjxwrwr24axm-source.drv':
>          specified: sha256-MEFa4YVjz2u3JhxEjpYxS7D1IsZ+zD0j4SIcGhfMLFM=
>             got:    sha256-o9/X9YwwcmkQ462/fUqOgb6OyQ5C23nyWuaKPFkz+QY=
> ```

That's weird, I just build `cosmic-initial-setup` without any errors
