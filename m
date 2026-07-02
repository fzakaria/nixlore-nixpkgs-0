From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: no separateDebugInfo for hosts without a platform
Date: Thu, 02 Jul 2026 19:48:10 +0000
Message-ID: <537404.r4620696730@nixpkgs.nixlore.dev>
In-Reply-To: <537404@nixpkgs.nixlore.dev>
References: <537404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537404#pullrequestreview-4620696730
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I honestly think this should be included when esp32 is added to `lib.systems` if this is specifically effects esp32. See https://github.com/NixOS/nixpkgs/pull/537404#discussion_r3515714216
