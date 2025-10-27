From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.10.4 -> 3.10.5
Date: Mon, 27 Oct 2025 12:43:16 +0000
Message-ID: <456046.c3451094418@nixpkgs.nixlore.dev>
In-Reply-To: <456046@nixpkgs.nixlore.dev>
References: <456046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456046#issuecomment-3451094418
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds to me like Postfix ignored MTA-STS/DANE policy results when servers had non-matching certificates. Not the end of the world, but whew.
