From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 16:26:58 +0000
Message-ID: <489040.r3780148456@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#pullrequestreview-3780148456
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM and I trust the author they have tested it with the following packages:

- `logseq`
- `grocy`
- `graphest`, but with the diff [here](https://github.com/NixOS/nixpkgs/commit/366191a9d10d599b984a38e5a3825617a9ea40fc)
