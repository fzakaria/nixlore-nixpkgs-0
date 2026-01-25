From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c_3_{1,2,3}: split man output
Date: Sun, 25 Jan 2026 20:21:08 +0000
Message-ID: <482693.c3797187412@nixpkgs.nixlore.dev>
In-Reply-To: <482693@nixpkgs.nixlore.dev>
References: <482693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482693#issuecomment-3797187412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: builder for '/nix/store/47npzlxlc48kvwzqjxnpka8hh1qvrwfy-mariadb-connector-c-3.1.21.drv' failed to produce output path for output 'man' at '/nix/store/47npzlxlc48kvwzqjxnpka8hh1qvrwfy-mariadb-connector-c-3.1.21.drv.chroot/root/nix/store/6kg96lrdc8dlkadzlpjz82m0y14ghfcn-mariadb-connector-c-3.1.21-man'

I don't understand this error - I can't reproduce it when merging this PR to branch `master`...
