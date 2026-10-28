From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-26.05] rhash: disable compile-time SHA-NI for x86_64 compatibility
Date: Wed, 28 Oct 2026 06:24:51 +0000
Message-ID: <579897.c6462284923@nixpkgs.nixlore.dev>
In-Reply-To: <579897@nixpkgs.nixlore.dev>
References: <579897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579897#issuecomment-6462284923
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, CI is going to keep failing I think because this is on the wrong branch, so CI tries to rebuild every dependent of cmake it needs...
