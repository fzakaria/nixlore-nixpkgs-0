From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.7.2 -> 1.8.1
Date: Thu, 24 Sep 2026 21:47:17 +0000
Message-ID: <562969.c5822787758@nixpkgs.nixlore.dev>
In-Reply-To: <562969@nixpkgs.nixlore.dev>
References: <562969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562969#issuecomment-5822787758
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .... it seems like clang doesn't recognize `-Werror=discarded-qualifiers`? ...

Indeed. Fixed in 4f9739eee32b. Thanks for reporting!
