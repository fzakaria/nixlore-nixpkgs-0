From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat-12.8
Date: Sat, 29 Nov 2025 12:00:43 +0000
Message-ID: <465920.c3591610481@nixpkgs.nixlore.dev>
In-Reply-To: <465920@nixpkgs.nixlore.dev>
References: <465920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465920#issuecomment-3591610481
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VeilSilence 
```
[andrew@kirill:~]$ egrep -r Unsuppo /etc/nixos/
/etc/nixos/configuration.nix:  nixpkgs.config.allowUnsupportedSystem = true;
```
