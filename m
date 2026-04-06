From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gridix: init at 4.1.0
Date: Mon, 06 Apr 2026 09:38:53 +0000
Message-ID: <504260.c4191440363@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260#issuecomment-4191440363
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this PR to Gridix 3.7.1.

- refreshed src.hash and cargoHash
- verified locally with nix-build -A gridix
- the build completed successfully and ran the package test suite during checkPhase

GitHub Release v3.7.1 and downstream packages (AUR/Homebrew) have already been updated.
