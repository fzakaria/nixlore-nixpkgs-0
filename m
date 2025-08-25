From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: widevine-cdm: x86 Google CDN returns 404
Date: Mon, 25 Aug 2025 14:06:57 +0000
Message-ID: <435671.c3220444870@nixpkgs.nixlore.dev>
In-Reply-To: <435671@nixpkgs.nixlore.dev>
References: <435671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435671#issuecomment-3220444870
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/NixOS/nixpkgs/pull/436790 to fix the immediate breakage, though we should probably still switch to another source in the long-term.
