From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netgen-mesher: fix build with pybind11 3
Date: Tue, 19 May 2026 17:15:28 +0000
Message-ID: <521600.r4321326658@nixpkgs.nixlore.dev>
In-Reply-To: <521600@nixpkgs.nixlore.dev>
References: <521600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521600#pullrequestreview-4321326658
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Then let's patch here and update later. :)

- Diff LGTM
- Verified that all of `python3{13,14}Packages.netgen-mesher` and `netgen` build on `x86_64-linux`
- Verified that the UI opens for all for the above packages on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
