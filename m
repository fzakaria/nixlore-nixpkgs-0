From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bubblewrap: 0.11.2 -> 0.12.0
Date: Fri, 28 Aug 2026 05:02:20 +0000
Message-ID: <556791.c5448651412@nixpkgs.nixlore.dev>
In-Reply-To: <556791@nixpkgs.nixlore.dev>
References: <556791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556791#issuecomment-5448651412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we want to assume kernel versions.  It seems better to keep the package more universal.  It might be used even outside NixOS.
