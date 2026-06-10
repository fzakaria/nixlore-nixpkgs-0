From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 2.51.0 -> 2.52.0
Date: Wed, 10 Jun 2026 07:42:30 +0000
Message-ID: <530229.c4667795987@nixpkgs.nixlore.dev>
In-Reply-To: <530229@nixpkgs.nixlore.dev>
References: <530229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530229#issuecomment-4667795987
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/chatmail/core/compare/v2.51.0...v2.52.0 this seems non breaking. So it makes sense to backport this to stable.

EDIT: ok on 26.05 we are behind by a few versions. I will open a manual backport PR for them.
EDIT: opened https://github.com/NixOS/nixpkgs/pull/530255 which I need to verify I've covered every PR.
