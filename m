From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lilex: use installFonts
Date: Wed, 20 May 2026 10:55:33 +0000
Message-ID: <513590.r4327737474@nixpkgs.nixlore.dev>
In-Reply-To: <513590@nixpkgs.nixlore.dev>
References: <513590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513590#pullrequestreview-4327737474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me (now):
```
ERROR: installFonts: Consider adding "webfont" to outputs to install woff/woff2 files.
ERROR: installFonts: Alternatively, set dontInstallWebfonts to silence this.
```
