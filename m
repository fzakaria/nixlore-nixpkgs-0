From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport staging-26.05] cpython: 3.11.16 -> 3.11.17, 3.12.14 -> 3.12.15, 3.13.15 -> 3.13.16, 3.14.7 -> 3.14.8
Date: Fri, 23 Oct 2026 07:02:17 +0000
Message-ID: <569137.c6359420027@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137#issuecomment-6359420027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin stdenv rebuild part is a bit painful, so if we want it, let's have it fast in there (and weight the price).
