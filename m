From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 03:08:01 +0000
Message-ID: <454144.c3430321205@nixpkgs.nixlore.dev>
In-Reply-To: <454144@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#issuecomment-3430321205
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's that 2 line patch. Can be vendored in if needed. That code wouldn't change for long.

Only halgari ever worked with macOS or even owns a mac- AFAIK, the mac version is missing things like protocol handling etc.

I only noted it cause we do run tests on macOS too- and the Stardew code accounts for it.
