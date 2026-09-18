From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clang-tools: wrapper is a bash script with a `#!/bin/sh` shebang, losing all include paths on non-NixOS hosts
Date: Fri, 18 Sep 2026 08:58:25 +0000
Message-ID: <564400.c5727679037@nixpkgs.nixlore.dev>
In-Reply-To: <564400@nixpkgs.nixlore.dev>
References: <564400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564400#issuecomment-5727679037
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed via https://github.com/NixOS/nixpkgs/pull/563394 - it's gone into staging so it will take a little while to appear on master.
