From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sequoia-sqop: 0.35.0 -> 0.37.3
Date: Fri, 23 Jan 2026 02:25:12 +0000
Message-ID: <482495.c3787828747@nixpkgs.nixlore.dev>
In-Reply-To: <482495@nixpkgs.nixlore.dev>
References: <482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482495#issuecomment-3787828747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I added a few semantic changes to the expression. I also decided to rename the attribute to `sequoia-sop` to make Nixpkgs fit the rest of the distributions on repository. Compare the following:

- https://repology.org/project/sequoia-sqop/versions
- https://repology.org/project/sequoia-sop/versions

The details are in the last commit message too.
