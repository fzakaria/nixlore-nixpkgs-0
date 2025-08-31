From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: lvm2.man (run path)
Date: Sun, 31 Aug 2025 09:38:26 +0000
Message-ID: <434933.c3239966639@nixpkgs.nixlore.dev>
In-Reply-To: <434933@nixpkgs.nixlore.dev>
References: <434933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434933#issuecomment-3239966639
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now that I have seen your patch I agree that the fix in LVM2 is fixing an upstream mix-up anyway, but the neat trick was meant to show that the upstream fix for the sandbox differences is possible both at NixOS and Nix levels.
