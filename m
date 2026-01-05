From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Mon, 05 Jan 2026 23:21:42 +0000
Message-ID: <453923.c3712444502@nixpkgs.nixlore.dev>
In-Reply-To: <453923@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#issuecomment-3712444502
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth would you be able to take a look at this? This PR and #453912 are part of an effort to break #387173 into manageable atomic commits.

The [remaining commits](https://github.com/jhol/nixpkgs/commits/docker-refactor/) are blocked by these PRs.

I hoped that dividing the work into smaller PRs would make it easier to get these changes reviewed, but it seems this approach has also stalled. Please let me know if there's anything I can do to help get these changes through the review process.
