From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Wed, 30 Jul 2025 04:39:28 +0000
Message-ID: <429347.c3134829216@nixpkgs.nixlore.dev>
In-Reply-To: <429347@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#issuecomment-3134829216
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 can you post the output of `otool -L ./result/bin/caesium-image-compressor`

try the latest commit. `nix build -L github:nixos/nixpkgs/refs/pull/429347/merge#caesium-image-compressor --refresh`
