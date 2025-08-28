From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.icoextract: 0.1.5 -> 0.2.0
Date: Thu, 28 Aug 2025 02:19:34 +0000
Message-ID: <437741.r3162827219@nixpkgs.nixlore.dev>
In-Reply-To: <437741@nixpkgs.nixlore.dev>
References: <437741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437741#pullrequestreview-3162827219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the `substituteInPlace` from `postInstall`: https://github.com/NixOS/nixpkgs/issues/308324
