From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix TestAzuriteGeneric.Empty exclusion on x86_64-darwin
Date: Sun, 08 Mar 2026 22:58:24 +0000
Message-ID: <498008.r3912146346@nixpkgs.nixlore.dev>
In-Reply-To: <498008@nixpkgs.nixlore.dev>
References: <498008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498008#pullrequestreview-3912146346
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

1. Confirmed that existing code breaks when built on x86_64-darwin
2. Confirmed that existing code works on aarch64-darwin
3. Confirmed that PR works on both

Thank you! LGTM

Reviewed-by: sarahec <sarahec@users.noreply.github.com>
