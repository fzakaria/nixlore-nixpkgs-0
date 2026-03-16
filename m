From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] inventree: drop
Date: Mon, 16 Mar 2026 12:14:47 +0000
Message-ID: <500291.c4067234374@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291#issuecomment-4067234374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the effort that @DavHau and @kurogeek already invested in getting this packaged, it would be great if there could have been an interative process rather than dropping it altogether. Especially since you took the time to point out a lot of issues that are now straightforward to fix.

The effort isn't lost because the packages can all be added back. But this should be done in small reviewable chunks. I'm happy to review those PRs.
I also didn't point out all issues and when reviewing a PR that fixes them only the diff is shown, meaning other existing issues will be overlooked. It's thus easier to start fresh, building on the old code as you see fit.
