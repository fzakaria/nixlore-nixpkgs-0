From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.5 -> 2.2.0.1, build from source, add update script
Date: Sun, 14 Dec 2025 23:57:04 +0000
Message-ID: <467649.c3652399287@nixpkgs.nixlore.dev>
In-Reply-To: <467649@nixpkgs.nixlore.dev>
References: <467649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467649#issuecomment-3652399287
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:

error: derivation '/nix/store/i45nk5ddbg8a6i6qkqx4g3vbk158fs7h-duplicati-2.2.0.1.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
