From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: backport 4.76.0
Date: Fri, 02 Oct 2026 19:48:57 +0000
Message-ID: <569463.c5960200874@nixpkgs.nixlore.dev>
In-Reply-To: <569463@nixpkgs.nixlore.dev>
References: <569463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569463#issuecomment-5960200874
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Difference between [671d60a](https://github.com/NixOS/nixpkgs/commit/671d60acc885bdbecfc41b901fb1889efae6de25) and original [4e208c0](https://github.com/NixOS/nixpkgs/commit/4e208c063fc8cd54b369cbcce1006005dcfd1844) may warrant inspection.

yes, it's because there have been a big refacto on master, so it's basically a merge, more than a cherry-pick. Maybe I shouldn't have called that a cherry-pick at all :-)
