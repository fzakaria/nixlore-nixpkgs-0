From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storage3: fix typo
Date: Wed, 13 Aug 2025 19:25:44 +0000
Message-ID: <430804.c3185245419@nixpkgs.nixlore.dev>
In-Reply-To: <430804@nixpkgs.nixlore.dev>
References: <430804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430804#issuecomment-3185245419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We *do* use ofborg to build, but that information is outdated as tests have shown in https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259786634. TLDR: You can use `python3Packages` just fine.
