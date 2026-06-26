From: "freyacodes" <freyacodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Fri, 26 Jun 2026 12:53:19 +0000
Message-ID: <534312.r4579505749@nixpkgs.nixlore.dev>
In-Reply-To: <534312@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#pullrequestreview-4579505749
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be working fine. I tested the AI masking on Linux x86_64.

Note that more configuration is likely required to get GPU acceleration to function. darktable was unable to pick up my Nvidia card, which was expected.

Reviewed-by: freyacodes <freyacodes@users.noreply.github.com>
