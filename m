From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.44-25 -> 2.44-50
Date: Sun, 27 Sep 2026 08:37:42 +0000
Message-ID: <567376.c5854261243@nixpkgs.nixlore.dev>
In-Reply-To: <567376@nixpkgs.nixlore.dev>
References: <567376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567376#issuecomment-5854261243
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft until I finished building.

cc @vcunat https://nvd.nist.gov/vuln/detail/cve-2026-19499 is the one high-rated CVE. staging-next seems too far in terms of binaries it has to send a glibc update in there, so I decided to still target staging.
