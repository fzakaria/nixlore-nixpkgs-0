From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: re-add removed maintainer contact
Date: Mon, 22 Sep 2025 07:09:33 +0000
Message-ID: <445087.c3317279792@nixpkgs.nixlore.dev>
In-Reply-To: <445087@nixpkgs.nixlore.dev>
References: <445087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445087#issuecomment-3317279792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nixpkgs, we collect maintainer information in a structured way in `meta.maintainers` and `meta.teams`. Package descriptions are not the right place to put this, thus closing on purely technical grounds.
