From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: fix build by preserving original filename
Date: Thu, 19 Mar 2026 07:41:37 +0000
Message-ID: <501183.r3973356977@nixpkgs.nixlore.dev>
In-Reply-To: <501183@nixpkgs.nixlore.dev>
References: <501183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501183#pullrequestreview-3973356977
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why moving it under `$out/libexec/copilot` will preserve the filename yet.
