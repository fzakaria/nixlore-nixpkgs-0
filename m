From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpaste:_45.3_=E2=86=92_45.5?=
Date: Sun, 31 May 2026 22:06:27 +0000
Message-ID: <526489.c4588238753@nixpkgs.nixlore.dev>
In-Reply-To: <526489@nixpkgs.nixlore.dev>
References: <526489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526489#issuecomment-4588238753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have finished review of changes in https://github.com/Keruspe/GPaste/compare/v45.3...v45.5, those look mostly okay.

I opened slight fix for https://github.com/Keruspe/GPaste/pull/482 since LLM seems to have generated unnecessarily complex code.

Unfortunately, https://github.com/Keruspe/GPaste/compare/v45.5...v45.6 has bunch more AI changes that will require greater scrutiny.

Like WTF is this:

https://github.com/Keruspe/GPaste/commit/cfb493d95d2b1164619e75b0d0ce8c85509183bd
