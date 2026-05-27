From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Wed, 27 May 2026 17:06:28 +0000
Message-ID: <506793.c4556787060@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4556787060
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't intend the comment to be blocking, so if nixpkgs committers are fine with the code simplification then sure, it seems fine.

Just wanted to highlight that attrset merges aren't actually too bad nowadays.
