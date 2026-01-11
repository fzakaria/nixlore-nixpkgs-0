From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.posix-waitpid: unbreak
Date: Sun, 11 Jan 2026 11:02:16 +0000
Message-ID: <478857.c3734403300@nixpkgs.nixlore.dev>
In-Reply-To: <478857@nixpkgs.nixlore.dev>
References: <478857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478857#issuecomment-3734403300
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther, the original Hackage package has no repo and hasn't been updated since 2010. However, there's a fork at https://github.com/GaloisInc/posix-waitpid which already has this fix.

We could switch to the fork if preferred.
