From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: patch to build with .NET 8 (from EOL .NET 6)
Date: Wed, 18 Feb 2026 13:06:31 +0000
Message-ID: <490249.r3819811560@nixpkgs.nixlore.dev>
In-Reply-To: <490249@nixpkgs.nixlore.dev>
References: <490249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490249#pullrequestreview-3819811560
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`deps.json` still has many .NET 6 dependencies, is that expected?
It doesn't change when re-running `openra.fetch-deps`.
