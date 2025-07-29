From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: drop weird LFS64 hacks
Date: Tue, 29 Jul 2025 07:57:32 +0000
Message-ID: <427411.c3131151493@nixpkgs.nixlore.dev>
In-Reply-To: <427411@nixpkgs.nixlore.dev>
References: <427411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427411#issuecomment-3131151493
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming the reason was just that somebody didn't know about `_FILE_OFFSET_BITS`
