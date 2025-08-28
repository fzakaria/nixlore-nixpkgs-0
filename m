From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta: fix darwin build
Date: Thu, 28 Aug 2025 13:13:40 +0000
Message-ID: <437370.c3233459261@nixpkgs.nixlore.dev>
In-Reply-To: <437370@nixpkgs.nixlore.dev>
References: <437370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437370#issuecomment-3233459261
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Community builder barfed on aarch64 but I think it's ok to merge as-is, probably some network flapping during the nixpkgs-review run.
