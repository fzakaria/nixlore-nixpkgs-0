From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gridix: init at 4.1.0
Date: Thu, 02 Apr 2026 22:34:29 +0000
Message-ID: <504260.c4180834569@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260#issuecomment-4180834569
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this PR to Gridix 3.6.0.

- refreshed src.hash and cargoHash
- verified locally with nix-build -A gridix
- the build completed successfully and ran the package test suite during checkPhase

GitHub Release v3.6.0 and downstream packages (AUR/Homebrew) have also been updated.
