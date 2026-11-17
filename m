From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 3.1.0 -> 3.2.0
Date: Tue, 17 Nov 2026 12:25:11 +0000
Message-ID: <588542.c6947969600@nixpkgs.nixlore.dev>
In-Reply-To: <588542@nixpkgs.nixlore.dev>
References: <588542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588542#issuecomment-6947969600
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whiel IIRC that's not an issue with draupnir *currently*, as its only postinstall deps are better-sqlite3 and matrix-sdk-crypto-nodejs, i'm not sure i like this precedent just out of abundance of precaution if another dependency gets added with a postbuild...
