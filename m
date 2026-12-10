From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: make libgnutls-dane optional
Date: Thu, 10 Dec 2026 09:37:00 +0000
Message-ID: <600029.c7581646931@nixpkgs.nixlore.dev>
In-Reply-To: <600029@nixpkgs.nixlore.dev>
References: <600029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600029#issuecomment-7581646931
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR, you might want to reconsider also unbound's nix expression, the parts around `withSlimLib`.
