From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsoup: libsoup: credential leakage via http redirects
Date: Sat, 05 Sep 2026 12:40:14 +0000
Message-ID: <488133.c5551882698@nixpkgs.nixlore.dev>
In-Reply-To: <488133@nixpkgs.nixlore.dev>
References: <488133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488133#issuecomment-5551882698
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, the patch was backported as https://gitlab.gnome.org/GNOME/libsoup/-/commit/2e8fd6739b275ae9bc17ccecdab2a970b1ecc081, which is not in 3.6.6. (Will put up a PR.)
