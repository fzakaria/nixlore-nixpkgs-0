From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9141: init at 9.14.1
Date: Sun, 21 Dec 2025 20:30:06 +0000
Message-ID: <463978.c3679440264@nixpkgs.nixlore.dev>
In-Reply-To: <463978@nixpkgs.nixlore.dev>
References: <463978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463978#issuecomment-3679440264
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying builds on a few different platforms. The build for darwin fails immediately in the patchPhase, #459113 is the fix for that.
