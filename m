From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Fri, 12 Dec 2025 19:46:46 +0000
Message-ID: <466042.c3647911877@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#issuecomment-3647911877
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ImUrX It seems a bit opaque as to how to set it, it looks like it will generate a config file on boot, but I've not seen this behavior, do you happen to know? I know that there is no config option to pass a path for example, and no other config option, so couldn't figure out how to change it.
```
slimevr-server --help
usage: slimevr.jar
 -h,--help      Show help
 -V,--version   Show version
```
