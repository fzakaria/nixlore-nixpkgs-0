From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Thu, 04 Jun 2026 20:00:34 +0000
Message-ID: <506303.c4625645499@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#issuecomment-4625645499
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage According to this post it sounds like they have an LFS bridge that will maintain backwards compatibility if I understand correctly. https://huggingface.co/blog/xet-on-the-hub

That is only if you are using `git-xet` right? But I don't think in this case you can't really use that cli tool because reproducability, unless I am wrong.
