From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 00:53:15 +0000
Message-ID: <559239.r5096576628@nixpkgs.nixlore.dev>
In-Reply-To: <559239@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#pullrequestreview-5096576628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks good.

Apparently, there is a precedent (4d28f658ba21fa7208a9ae31f3a754f4703a12df) for the nginx thing.

Just be careful of `config.ini`.
