From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2026.7.1 -> 2026.7.2
Date: Fri, 24 Jul 2026 13:25:23 +0000
Message-ID: <530021.c5070356006@nixpkgs.nixlore.dev>
In-Reply-To: <530021@nixpkgs.nixlore.dev>
References: <530021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530021#issuecomment-5070356006
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I am unable to do `open ~/.nix-profile/Applications/Halloy.app` after having this installed with `nix profile add nixpkgs#halloy`, failing with:
```
_LSOpenURLsWithCompletionHandler() failed with error -10669.
```

It is my first time installing Halloy via. Nix so I am not sure if this issue existed beforehand
