From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] libpng: 1.6.51 -> 1.6.52 (CVE-2025-66293)
Date: Thu, 04 Dec 2025 13:35:31 +0000
Message-ID: <467790.c3612302113@nixpkgs.nixlore.dev>
In-Reply-To: <467790@nixpkgs.nixlore.dev>
References: <467790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467790#issuecomment-3612302113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's stage this early, as it's even a stdenv rebuild on darwin.
