From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch-ui: migrate to python-slugify to fix build
Date: Tue, 19 Aug 2025 19:10:31 +0000
Message-ID: <434698.c3201914981@nixpkgs.nixlore.dev>
In-Reply-To: <434698@nixpkgs.nixlore.dev>
References: <434698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434698#issuecomment-3201914981
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream patch was merged (but can't be fetchpatch-ed due to merge conflicts). Upstream also says the deb/rpm was using this slugify basically forever, so this should be fine.
