From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.9.7 -> 1.10.0
Date: Fri, 05 Dec 2025 18:56:36 +0000
Message-ID: <467931.c3618149461@nixpkgs.nixlore.dev>
In-Reply-To: <467931@nixpkgs.nixlore.dev>
References: <467931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467931#issuecomment-3618149461
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was kind of surprised they were able to do this as a 1.10 instead of a 2.0, FWIW. The v2 certs, IPv6 support, and PKCS#11 are big features, but if their presence doesn't break anything this is backportable.
