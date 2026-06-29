From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.0.0
Date: Mon, 29 Jun 2026 05:00:30 +0000
Message-ID: <530500.c4829135547@nixpkgs.nixlore.dev>
In-Reply-To: <530500@nixpkgs.nixlore.dev>
References: <530500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530500#issuecomment-4829135547
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eeh, I don't know why, but `nixpkgs-review` fails on my system https://emojis.tornaxo7.de/catHmmm.png

That's the error message:
```
error: hash mismatch in fixed-output derivation '/nix/store/g9d3hfkzxjm6pv6i344al5gg5rnyic05-source.drv':
           likely URL: (unknown)
            specified: sha256-XaNNqQ7YcAuINSrG0Ri8qRA7b5iJPTbTKlFutKw2MQU=
                  got: sha256-IqnHSePtSTWjK5WmSMh0dS9q89DHOXES7eGBjhsJ8Cc=
        expected path: /nix/store/ij5y892jcwm0pd98r42sp0l39czsf75g-source
             got path: /nix/store/2fzk9hlhr9j95is8vwa2hi159067sh8b-source
```
