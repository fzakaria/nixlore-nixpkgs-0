From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Thu, 21 May 2026 11:24:03 +0000
Message-ID: <522397.c4507717572@nixpkgs.nixlore.dev>
In-Reply-To: <522397@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397#issuecomment-4507717572
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix and for flagging it. You're right — the description went out with backslash-escaped backticks throughout, which broke the inline-code rendering. I've just cleaned up the remaining escaped backticks in the checklist section as well. Apologies for the noise.
