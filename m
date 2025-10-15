From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Wed, 15 Oct 2025 08:59:54 +0000
Message-ID: <429835.c3405320677@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3405320677
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron sorry for the delay. Pulled in and rebased.

Will standalone `garak` get all the optional dependencies or do I need to do an `overrideAttrs` and squash them into `dependencies`?
