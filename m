From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: Apply Fedora patch to fix test/fts3corrupt4.test on big-endian, make test failures fatal again
Date: Sun, 30 Aug 2026 01:55:13 +0000
Message-ID: <554480.c5466105148@nixpkgs.nixlore.dev>
In-Reply-To: <554480@nixpkgs.nixlore.dev>
References: <554480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554480#issuecomment-5466105148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to apply that? I assume we would want the tests to either succeed with zero issues or actually fail the build?

Yeah, probably, or we wait for the next release. This has been broken for long I assume.
