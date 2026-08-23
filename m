From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 23 Aug 2026 16:38:17 +0000
Message-ID: <548283.c5387106717@nixpkgs.nixlore.dev>
In-Reply-To: <548283@nixpkgs.nixlore.dev>
References: <548283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283#issuecomment-5387106717
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that my test is heavily affected by the bugs described in #302965 & tesseract-ocr/tesseract#4430. The test sometimes takes a very long to either complete. Hence until those are fixed, I will convert this back to a draft.
