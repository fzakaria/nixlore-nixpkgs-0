From: "poschi3" <poschi3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsedmarc: 8.18.6 -> 6.18.7
Date: Thu, 04 Dec 2025 13:43:53 +0000
Message-ID: <440926.c3612336247@nixpkgs.nixlore.dev>
In-Reply-To: <440926@nixpkgs.nixlore.dev>
References: <440926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440926#issuecomment-3612336247
X-GitHub-Login: poschi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NickCao and @talyz I'm not sure if this is correct. The major version decreased from 8 to 6. In the repository there is no **6**.18.7 (but a tag for **8**.18.7). The link to the changelog in the PR description leads to a "404 - page not found" error.

After 8.18.6 there are tags for 8.18.7, 8.19.0 and 8.19.1. The current version is 9.0.2. I also noticed that not [every tag](https://github.com/domainaware/parsedmarc/tags) also have a [release](https://github.com/domainaware/parsedmarc/releases).

In the [diff between 8.18.6 and 8.18.7](https://github.com/domainaware/parsedmarc/compare/8.18.6...8.18.7) I can see some commits mentioning **6**.18.7:
* https://github.com/domainaware/parsedmarc/commit/9f339e11f59b93f03f9a078f91e8b89ada25d3fc
* https://github.com/domainaware/parsedmarc/commit/4b3d32c5a638de721e17ff28ae9435d96660c021
