From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.18.1 -> 1.18.4
Date: Tue, 29 Sep 2026 03:01:38 +0000
Message-ID: <564674.r5347197751@nixpkgs.nixlore.dev>
In-Reply-To: <564674@nixpkgs.nixlore.dev>
References: <564674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564674#pullrequestreview-5347197751
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

generally seems solid. changelog looks good and non-breaking, as does a quick skim of the non-test non-translation parts of the diff. built on {x86_64,aarch64}-linux, and used a few flatpak apps with this update on my x86_64-linux system. everything seems fine, let's go for it.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
