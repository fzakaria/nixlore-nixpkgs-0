From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: 1.6.18 -> 1.6.19
Date: Thu, 10 Sep 2026 21:54:22 +0000
Message-ID: <557693.c5625951340@nixpkgs.nixlore.dev>
In-Reply-To: <557693@nixpkgs.nixlore.dev>
References: <557693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557693#issuecomment-5625951340
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. On Linux just dropping the substitution that fails seems to build with `clangStdenv`. Does the resulting package actually build / work on Darwin?
