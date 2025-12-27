From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sat, 27 Dec 2025 00:35:42 +0000
Message-ID: <474456.c3693520898@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3693520898
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `@args` pattern. About pinning dependencies we really don't have better way to handle them, i know that focus of @NixOS/nixpkgs-core is to remove and then disallow by-name overrides
