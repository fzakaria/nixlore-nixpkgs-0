From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kf5gpgmepp: drop
Date: Tue, 25 Nov 2025 17:39:34 +0000
Message-ID: <455601.c3576791468@nixpkgs.nixlore.dev>
In-Reply-To: <455601@nixpkgs.nixlore.dev>
References: <455601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455601#issuecomment-3576791468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason for the wording in the alias is because if #451898 is merged, it will no longer be bundled with gpgme, but rather broken out into https://dev.gnupg.org/source/gpgmepp/ (which is currently unpackaged).

That PR now contains a commit packaging gpgmepp.
