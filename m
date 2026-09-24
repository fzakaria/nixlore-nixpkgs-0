From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins-community: init at 2.3.3
Date: Thu, 24 Sep 2026 20:26:32 +0000
Message-ID: <564913.c5821697386@nixpkgs.nixlore.dev>
In-Reply-To: <564913@nixpkgs.nixlore.dev>
References: <564913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564913#issuecomment-5821697386
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, as https://github.com/NixOS/nixpkgs/pull/510072 implements this already, I think its reasonable to close this PR in favour of that. I also maintain the buildstream-plugins package, and BuildStream/Buildbox, and soon buildstream-sbom.

I'm happy for additional maintainers to be added if they have the time and due diligence when it comes to uprevs, but for now, I don't think there's a lot of value in three separate PRs all doing the same thing.
