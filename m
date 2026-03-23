From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pint-xarray: fix build
Date: Mon, 23 Mar 2026 15:00:55 +0000
Message-ID: <502428.c4111297871@nixpkgs.nixlore.dev>
In-Reply-To: <502428@nixpkgs.nixlore.dev>
References: <502428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502428#issuecomment-4111297871
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, upstream fixed also the other 2 (3 actually) test failures in another PR. I checked out locally this PR and modified it as needed. NOTE that it is customary to add comments to patches, and try to express test failures to upstream. In this case, if you have done it they would have referred you to the PR that fixed these tests. See also:

- https://github.com/xarray-contrib/pint-xarray/issues/375
