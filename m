From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: Fix on Darwin
Date: Tue, 26 May 2026 22:35:29 +0000
Message-ID: <524614.c4549599599@nixpkgs.nixlore.dev>
In-Reply-To: <524614@nixpkgs.nixlore.dev>
References: <524614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524614#issuecomment-4549599599
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `aarch64-darwin`

  :x: 1 package failed to build:

- rbdoom-3-bfg

  :white_check_mark: 2 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev

rbdoom-3-bfg is already failing on Darwin and would be fixed in #465115
