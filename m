From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cnvkit: fix build error and failing tests
Date: Wed, 06 Aug 2025 09:28:42 +0000
Message-ID: <431215.c3158604352@nixpkgs.nixlore.dev>
In-Reply-To: <431215@nixpkgs.nixlore.dev>
References: <431215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431215#issuecomment-3158604352
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the `pomegranate` patch file is not used (as you rely on `fetchpatch`). Am I missing something?
