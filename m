From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 20:32:30 +0000
Message-ID: <491472.c3916949726@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3916949726
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.

Also, I updated to 1.10.0 instead of 1.11.0 because the latest version needs minisbd, which hasn't yet been packaged for nix. I figured I'd tackle that in a future PR to avoid bloating this one too much.
