From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] msbuild-structured-log-viewer: miscellaneous updates
Date: Mon, 16 Mar 2026 16:12:42 +0000
Message-ID: <500060.c4068866274@nixpkgs.nixlore.dev>
In-Reply-To: <500060@nixpkgs.nixlore.dev>
References: <500060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500060#issuecomment-4068866274
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For [078ee14](https://github.com/NixOS/nixpkgs/commit/078ee1451874fda7184d02fd161f1cdee189d933), avalonia native deps should be fixed in pkgs/build-support/dotnet/fetch-nupkg/overrides.nix if possible.

Do you think it would be acceptable to implicitly add autoPatchcilHook to all packages using avalonia?
