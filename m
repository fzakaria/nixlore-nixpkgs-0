From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: patch to build with .NET 8 (from EOL .NET 6)
Date: Thu, 19 Feb 2026 20:04:05 +0000
Message-ID: <490249.c3929636841@nixpkgs.nixlore.dev>
In-Reply-To: <490249@nixpkgs.nixlore.dev>
References: <490249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490249#issuecomment-3929636841
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I ran `nix-build -A openra.fetch-deps` and `./result`, but there were no changes to `deps.json`.
