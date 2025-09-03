From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.2 -> 0.3
Date: Wed, 03 Sep 2025 07:10:21 +0000
Message-ID: <430623.c3247970685@nixpkgs.nixlore.dev>
In-Reply-To: <430623@nixpkgs.nixlore.dev>
References: <430623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430623#issuecomment-3247970685
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could also sneak in a `touch $out/lib/xrizer/bin/version.txt`? Not a big thing, just prevents Steam from clobbering the file on startup.
