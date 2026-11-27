From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault on polar pattern
Date: Fri, 27 Nov 2026 15:42:03 +0000
Message-ID: <593779.c7222375984@nixpkgs.nixlore.dev>
In-Reply-To: <593779@nixpkgs.nixlore.dev>
References: <593779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593779#issuecomment-7222375984
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah. This looks related to: [#574647](https://github.com/NixOS/nixpkgs/pull/574647) See also: [GCC Bug 127917](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127917) Upstream issue: [FreeCAD/FreeCAD#33616](https://github.com/FreeCAD/FreeCAD/issues/33616)

Thanks. I'll try to draft a pull request to update occt to 8.0.2 when i setup my build machine.
