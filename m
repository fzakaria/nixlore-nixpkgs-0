From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Specify PHP_BUILD_PROVIDER "nix"
Date: Wed, 02 Dec 2026 08:22:32 +0000
Message-ID: <595750.c7339359399@nixpkgs.nixlore.dev>
In-Reply-To: <595750@nixpkgs.nixlore.dev>
References: <595750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595750#issuecomment-7339359399
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built locally:
```
./result/bin/php -i | grep -i 'build provider'
Build Provider => nix
```
