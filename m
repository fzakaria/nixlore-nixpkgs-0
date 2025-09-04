From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sshwifty: init module and test
Date: Thu, 04 Sep 2025 16:34:06 +0000
Message-ID: <437851.rc2322753427@nixpkgs.nixlore.dev>
In-Reply-To: <437851.rc2320820837@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev> <437851.rc2320820837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851#discussion_r2322753427
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sshwifty.nix b/nixos/tests/web-apps/sshwifty.nix

Actually, that didn't take too long to figure out. I mostly copied the code from the Sshwifty frontend.

@SigmaSquadron Can you please take a look at this commit? https://github.com/ungeskriptet/nixpkgs/commit/97c7b8d
I haven't pushed it yet to this PR because I was unsure and didn't see any other tests use Node.js like this.
