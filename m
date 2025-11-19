From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Wed, 19 Nov 2025 16:58:06 +0000
Message-ID: <463218.c3553753683@nixpkgs.nixlore.dev>
In-Reply-To: <463218@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#issuecomment-3553753683
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any evidence? 👀

Yeah, a quick grep shows that a 800+ packages where a bunch of us decided to manually specify this over 5 who hardcoded `--help`.
