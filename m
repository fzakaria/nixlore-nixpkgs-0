From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault on polar pattern
Date: Fri, 27 Nov 2026 15:27:10 +0000
Message-ID: <593779.c7222074630@nixpkgs.nixlore.dev>
In-Reply-To: <593779@nixpkgs.nixlore.dev>
References: <593779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593779#issuecomment-7222074630
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.
This looks related to: #574647
See also: [GCC Bug 127917](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127917)
Upstream issue: https://github.com/FreeCAD/FreeCAD/issues/33616
