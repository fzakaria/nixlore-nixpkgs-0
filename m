From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.1.20 -> 1.1.34
Date: Sun, 02 Aug 2026 03:05:07 +0000
Message-ID: <548293.c5154848270@nixpkgs.nixlore.dev>
In-Reply-To: <548293@nixpkgs.nixlore.dev>
References: <548293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548293#issuecomment-5154848270
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lld was only set to be used on aarch64-linux, so no, that wasn't why it didn't build without clang
