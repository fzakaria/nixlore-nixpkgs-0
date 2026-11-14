From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.containerapp: relax Kubernetes version pin
Date: Sat, 14 Nov 2026 15:33:53 +0000
Message-ID: <585108.rc4574342263@nixpkgs.nixlore.dev>
In-Reply-To: <585108.patch.76f304afc027@nixpkgs.nixlore.dev>
References: <585108@nixpkgs.nixlore.dev> <585108.patch.76f304afc027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585108#discussion_r4574342263
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix

instead of relaxing the dep can we bump it up to 1.11.5
