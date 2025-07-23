From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.75.1 -> 2.76.0
Date: Wed, 23 Jul 2025 07:25:36 +0000
Message-ID: <426374.c3106255556@nixpkgs.nixlore.dev>
In-Reply-To: <426374@nixpkgs.nixlore.dev>
References: <426374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426374#issuecomment-3106255556
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `gh.overrideAttrs (_: { env.GOTOOLCHAIN = "local"; })` work?
