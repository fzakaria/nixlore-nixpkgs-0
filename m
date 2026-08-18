From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopxd2: fix pname
Date: Tue, 18 Aug 2026 08:46:27 +0000
Message-ID: <553712.r4959120029@nixpkgs.nixlore.dev>
In-Reply-To: <553712@nixpkgs.nixlore.dev>
References: <553712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553712#pullrequestreview-4959120029
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.autopxd2` build on `x86_64-linux`
- Verified basic functionality of all of `python3{13,14}Packages.autopxd2` on `x86_64-linux` (note: this required a shell with `clang`)

Thanks for the fix!

Note: Please make sure to fill out the PR template next time.

Reviewed-by: thunze <thunze@users.noreply.github.com>
