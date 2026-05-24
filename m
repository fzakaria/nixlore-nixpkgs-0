From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Sun, 24 May 2026 11:43:07 +0000
Message-ID: <522397.c4528447065@nixpkgs.nixlore.dev>
In-Reply-To: <522397@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397#issuecomment-4528447065
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siriobalmelli Could you explain please why did you use `asciidoctor-with-extensions` and not `asciidoctor` in `tsduck`? (See https://github.com/NixOS/nixpkgs/commit/ad3be8ee87ae7e5c489c4afc9263c649672ac392) I tested with `asciidoctor` and it worked just fine.
