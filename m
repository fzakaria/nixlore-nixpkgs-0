From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2: fix build with abseil-cpp 20260817
Date: Mon, 09 Nov 2026 13:43:39 +0000
Message-ID: <571663.c6741554723@nixpkgs.nixlore.dev>
In-Reply-To: <571663@nixpkgs.nixlore.dev>
References: <571663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571663#issuecomment-6741554723
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we were already on Icinga 2.16.6, I had fixed it with

* https://github.com/Icinga/icinga2/pull/11093

instead, I guess.

IMAO already bumping wouldn't hurt, as it doesn't build anyway.
