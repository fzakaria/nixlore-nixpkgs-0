From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inetutils: fix darwin builds not working due to warning
Date: Mon, 16 Feb 2026 20:57:11 +0000
Message-ID: <489909.c3910482257@nixpkgs.nixlore.dev>
In-Reply-To: <489909@nixpkgs.nixlore.dev>
References: <489909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489909#issuecomment-3910482257
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging* cycles would delay the fix by weeks.  I don't expect we want that, so I avoided the big linux rebuilds for now.  (and GitHub would no longer merge without conflicts from that October's merge base)
