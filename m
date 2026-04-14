From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: add gappsWrapperArgs to qtWrapperArgs
Date: Tue, 14 Apr 2026 06:47:33 +0000
Message-ID: <509718.c4241794024@nixpkgs.nixlore.dev>
In-Reply-To: <509718@nixpkgs.nixlore.dev>
References: <509718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509718#issuecomment-4241794024
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After hours of local compiling, I was able to confirm that the changes of PR #507455 rebased onto `master` (https://github.com/das-g/nixpkgs/compare/0b80b76b...42b1161a) do indeed solve this problem for KMyMoney, too. (Based on `staging` as that PR currently is (and should be), it probably would have been even more hours of local compiling.)
