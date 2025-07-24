From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Thu, 24 Jul 2025 11:03:38 +0000
Message-ID: <426629.c3113032571@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3113032571
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not merging because of a regression in https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113024199.

Edit: Will wait for the channel to be unblocked in case there are any other eval errors hiding that require a revert of the linux commit.
