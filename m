From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 3
Date: Tue, 19 Aug 2025 13:32:10 +0000
Message-ID: <434924.r3132370104@nixpkgs.nixlore.dev>
In-Reply-To: <434924@nixpkgs.nixlore.dev>
References: <434924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434924#pullrequestreview-3132370104
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only 3 files were actually changed:
- one for an argument change (`jre` -> `jre8`, which was provide via all-packages)
- two where `default.nix` import was changed to `package.nix`

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
