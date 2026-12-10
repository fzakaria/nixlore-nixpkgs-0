From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.8.2 -> 5.9.4
Date: Thu, 10 Dec 2026 19:20:34 +0000
Message-ID: <599951.c7597640748@nixpkgs.nixlore.dev>
In-Reply-To: <599951@nixpkgs.nixlore.dev>
References: <599951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599951#issuecomment-7597640748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes vulnerabilities in flask-security itself and removes the dependency on [insecure bleach](https://github.com/NixOS/nixpkgs/issues/599355), so I'm against holding this back.
