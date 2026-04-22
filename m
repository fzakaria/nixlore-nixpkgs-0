From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-evaluator: init at 1.7.7
Date: Wed, 22 Apr 2026 13:12:44 +0000
Message-ID: <507555.c4296487560@nixpkgs.nixlore.dev>
In-Reply-To: <507555@nixpkgs.nixlore.dev>
References: <507555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507555#issuecomment-4296487560
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 507555` Commit: `d0438e2a6035960c55986daad1b7e29c500d97d0`
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * jpmml-evaluator
> 
> ```nix
>  error: hash mismatch in fixed-output derivation '/nix/store/9w0pp13g99402jkyz8g239sn3g6v026i-maven-deps-jpmml-evaluator-1.7.7.drv':
>             likely URL: (unknown)
>              specified: sha256-7HabnY9lxQTc7XjXEMbaQk23UGR4y7pbTsPOTTefT3E=
>                       got: sha256-8dvM9g/X7lURUW5JPnmB4KGr1Y4WVK1T7/pHy8Y4aO4=
> ```

thanks! wonder what went wrong there
