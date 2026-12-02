From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.25.39 -> 0.25.72
Date: Wed, 02 Dec 2026 12:54:06 +0000
Message-ID: <596309.c7346053407@nixpkgs.nixlore.dev>
In-Reply-To: <596309@nixpkgs.nixlore.dev>
References: <596309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596309#issuecomment-7346053407
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build error :
```
 error: derivation '/nix/store/rmbs6dl6bal57p4bjwbilybgzgj7wi1r-jackett-0.25.72.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
