From: "savalet" <savalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update winbox version and hashes in package.nix
Date: Thu, 30 Oct 2025 09:41:20 +0000
Message-ID: <456941.c3466977028@nixpkgs.nixlore.dev>
In-Reply-To: <456941@nixpkgs.nixlore.dev>
References: <456941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456941#issuecomment-3466977028
X-GitHub-Login: savalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is already up to date on the unstable branch (latest PR #454235).
To update it on the release branch, you must first make a backport PR to release-25.05.
However, I will let others explain this to you in more detail, but remember that you should not make a PR to any branch other than the unstable branch to modify a package.
