From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-collections: enable tests
Date: Tue, 28 Jul 2026 07:22:49 +0000
Message-ID: <546134.r4794799507@nixpkgs.nixlore.dev>
In-Reply-To: <546134@nixpkgs.nixlore.dev>
References: <546134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546134#pullrequestreview-4794799507
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.{jaraco-collections,jaraco-email,distutils,importlib-resources}` build on `x86_64-linux`
- Verified that the output of both `python3{13,14}Packages.jaraco-collections` stays the same minus store path differences

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
