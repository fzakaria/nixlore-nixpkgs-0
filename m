From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Sat, 13 Dec 2025 12:23:48 +0000
Message-ID: <469989.c3649335403@nixpkgs.nixlore.dev>
In-Reply-To: <469989@nixpkgs.nixlore.dev>
References: <469989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469989#issuecomment-3649335403
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all changes to the ci/ and .github/ trees are always backported.

Sorry, I wasn't aware of this. You're right, I removed the backport labels because https://github.com/NixOS/nixpkgs/pull/465406 was not backported. However, with https://github.com/NixOS/nixpkgs/pull/470296 and https://github.com/NixOS/nixpkgs/pull/470297 merged, https://github.com/NixOS/nixpkgs/pull/470278 and https://github.com/NixOS/nixpkgs/pull/470279 are good to go
