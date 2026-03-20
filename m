From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{sass,browserify}: drop
Date: Fri, 20 Mar 2026 12:49:15 +0000
Message-ID: <495571.c4097775894@nixpkgs.nixlore.dev>
In-Reply-To: <495571@nixpkgs.nixlore.dev>
References: <495571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495571#issuecomment-4097775894
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I understood. For browserify since it seems to be a 'leaf' package, I figured it'd make most sense to repackage it outside of nixpkgs, and was wondering if you had any feedback on the way of packaging outside of nixpkgs I used at   https://codeberg.org/raboof/browserify/. If you don't that's totally fine too :) .
