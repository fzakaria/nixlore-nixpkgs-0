From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 20 Jan 2026 20:05:55 +0000
Message-ID: <479404.c3774715214@nixpkgs.nixlore.dev>
In-Reply-To: <479404@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#issuecomment-3774715214
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the fix on Apple, @lafrenierejm; I applied it.

@lucasbergman Mind double-checking this? I don't see `-DBIND_8_COMPAT` anywhere in this PR's diff, and the PR build is still failing on aarch64-darwin…
