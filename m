From: "dubyatp" <dubyatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Tue, 20 Jan 2026 15:42:16 +0000
Message-ID: <476906.c3773544880@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3773544880
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried the newest nixos-unstable yet but [as mentioned](https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3734986443) i did manually remove the offending lines with an override and haven't had any problems since. I'll remove the override and do a flake update when i get home to confirm before closing
