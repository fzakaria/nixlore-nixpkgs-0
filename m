From: "Keruspe" <Keruspe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpaste:_45.3_=E2=86=92_45.5?=
Date: Sat, 06 Jun 2026 11:56:08 +0000
Message-ID: <526489.c4638458695@nixpkgs.nixlore.dev>
In-Reply-To: <526489@nixpkgs.nixlore.dev>
References: <526489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526489#issuecomment-4638458695
X-GitHub-Login: Keruspe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 45.6 is substantially larger indeed. 45.4 and 45.5 were classical maintenance releases while 45.6 is focused at back porting a series of mostly bugfixes from master for long overdue issues.

Another look is always greatly appreciated, thanks! Note that I would never push unreviewed LLM things, in this context they merely got used as macro-expansion tools or linters.

WRT the commit you linked, as a distribution packager myself, I couldn't agree more on the WTF part. I do not understand either why would Debian require this to be explicitly listed, but then... nothing surprises me anymore with Debian, and I don't think it hurts anything
