From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] gnutls: fix cross-compilation failure since 3.8.12
Date: Thu, 19 Mar 2026 07:57:37 +0000
Message-ID: <501116.c4088441243@nixpkgs.nixlore.dev>
In-Reply-To: <501116@nixpkgs.nixlore.dev>
References: <501116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501116#issuecomment-4088441243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right.  I didn't realize that 25.11 is also affected.  I now confirmed that it is and this fixes the build.
