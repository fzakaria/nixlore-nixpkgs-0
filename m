From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Mon, 23 Nov 2026 13:47:47 +0000
Message-ID: <573053.c7103039749@nixpkgs.nixlore.dev>
In-Reply-To: <573053@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053#issuecomment-7103039749
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time i refactored this code, i came to the same conclusions as @Ma27 and also found no practical difference between the modes, at least none that isn't super noisy.

That said, i think we need a collection of easy and problematic screenshots that we test tesseract and its settings on to really improve significantly based on that data.
