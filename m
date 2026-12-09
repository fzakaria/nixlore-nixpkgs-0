From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 16:43:39 +0000
Message-ID: <599710.c7558658779@nixpkgs.nixlore.dev>
In-Reply-To: <599710@nixpkgs.nixlore.dev>
References: <599710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599710#issuecomment-7558658779
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the nixos-rebuild-ng change from this PR.
I think the right thing to do is changing the package attribute and pname to nixos-rebuild. I can open a PR for that.
