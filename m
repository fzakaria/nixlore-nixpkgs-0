From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueboy: init at 0.1.0, maintainers: add chetanjangir0
Date: Mon, 27 Oct 2025 07:47:43 +0000
Message-ID: <456106.c3449916920@nixpkgs.nixlore.dev>
In-Reply-To: <456106@nixpkgs.nixlore.dev>
References: <456106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456106#issuecomment-3449916920
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we do have certain [notability requirements for new packages](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). We seek packages that already have a well-established ecosystem of users, and we generally avoid packaging software that was only recently released.

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.
>
> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

At this time, it is questionable whether or not your software fulfills these requirements, so this package addition cannot be accepted. However, once you promote your software elsewhere and it becomes a viable and well-known choice in its niche, you are more than welcome to open a new pull request to add it to Nixpkgs.
