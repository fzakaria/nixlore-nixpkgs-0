From: "Fare-spec" <Fare-spec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waterfox: init at 6.6.12
Date: Wed, 29 Apr 2026 18:31:29 +0000
Message-ID: <514810.c4346457851@nixpkgs.nixlore.dev>
In-Reply-To: <514810@nixpkgs.nixlore.dev>
References: <514810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514810#issuecomment-4346457851
X-GitHub-Login: Fare-spec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the context.

I moved the package to `pkgs/by-name/wa/waterfox/package.nix`.

I was not aware of the two existing Waterfox PRs. Given the maintainer requirement for Firefox-like browsers, I understand this should not be merged unless a committer is willing to co-maintain it.

For now, I can either:
- keep this PR open as another binary-based implementation for comparison, or
- close it in favor of one of the existing PRs if that is preferred.
