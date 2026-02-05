From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.4.6 -> 2.6.3
Date: Thu, 05 Feb 2026 18:08:02 +0000
Message-ID: <486754.c3855333992@nixpkgs.nixlore.dev>
In-Reply-To: <486754@nixpkgs.nixlore.dev>
References: <486754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486754#issuecomment-3855333992
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/487293 ([CVE-2026-25053](https://nvd.nist.gov/vuln/detail/CVE-2026-25053)).
Partially fixes this as it is vulnerable on stable: https://github.com/NixOS/nixpkgs/issues/487297 ([CVE-2026-25115](https://nvd.nist.gov/vuln/detail/CVE-2026-25115)).
