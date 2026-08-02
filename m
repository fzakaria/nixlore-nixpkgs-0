From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.1.20 -> 1.1.34
Date: Sun, 02 Aug 2026 02:27:40 +0000
Message-ID: <548293.c5154675707@nixpkgs.nixlore.dev>
In-Reply-To: <548293@nixpkgs.nixlore.dev>
References: <548293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548293#issuecomment-5154675707
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, you can manually build packages via `nixpkgs-review-gha` without opening a PR.
You can use the `build` workflow with the `github:usr/repo/rev#pkg` flake reference thingy.
But yeah, the normal `review` workflow is sometimes better as it generates reports.
