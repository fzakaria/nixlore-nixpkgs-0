From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdown: 5.2.1 -> 6.1.0
Date: Fri, 24 Jul 2026 21:25:51 +0000
Message-ID: <509252.c5074571806@nixpkgs.nixlore.dev>
In-Reply-To: <509252@nixpkgs.nixlore.dev>
References: <509252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509252#issuecomment-5074571806
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/511460 / [CVE-2026-40491](https://nvd.nist.gov/vuln/detail/CVE-2026-40491)

6.0.0 includes a breaking change but it would be appropriate to bump to 26.05 to 5.2.2
