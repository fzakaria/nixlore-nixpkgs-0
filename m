From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: fix build issue related to cmake 4.
Date: Mon, 27 Oct 2025 09:12:56 +0000
Message-ID: <453473.c3450212127@nixpkgs.nixlore.dev>
In-Reply-To: <453473@nixpkgs.nixlore.dev>
References: <453473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453473#issuecomment-3450212127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, why not.  `python312Packages.galario` has been failing on Hydra for much longer than this, so let's not couple that failure with this fix.
