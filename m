From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add Freikugel
Date: Mon, 27 Oct 2025 16:18:14 +0000
Message-ID: <456024.c3452154895@nixpkgs.nixlore.dev>
In-Reply-To: <456024@nixpkgs.nixlore.dev>
References: <456024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456024#issuecomment-3452154895
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainer entry is normally populated in the same PR where you submit a new package/module[^1] (that'd be #456025 for you), you must've misunderstood [the assignment](https://github.com/NixOS/nixpkgs/blob/3d0a54f9f4c27fc86f5b7cc64de732bebacc37d7/CONTRIBUTING.md#commit-conventions): it's `make a separate commit`, not `make a separate PR`

[^1]: yes, PRs can contain more than one commit
