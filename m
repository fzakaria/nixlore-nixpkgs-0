From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 2.2.0 -> 2.3.1
Date: Sat, 21 Nov 2026 01:06:11 +0000
Message-ID: <590854.c7054792947@nixpkgs.nixlore.dev>
In-Reply-To: <590854@nixpkgs.nixlore.dev>
References: <590854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590854#issuecomment-7054792947
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2026-129975, which gnupg is calling a "critical security bug": https://lists.gnupg.org/pipermail/gnupg-announce/2026q4/000517.html
