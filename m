From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backrefs: 5.9 -> 6.0.1
Date: Mon, 04 Aug 2025 07:18:47 +0000
Message-ID: <430841.c3149419522@nixpkgs.nixlore.dev>
In-Reply-To: <430841@nixpkgs.nixlore.dev>
References: <430841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430841#issuecomment-3149419522
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks `mkdocs-material` where `backrefs` is used. AFAIK, it is not used somewhere else, so I would suggest to wait before merging this one.
