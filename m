From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-rust: fix python version inconsistency
Date: Thu, 25 Dec 2025 12:30:50 +0000
Message-ID: <473299.c3691397152@nixpkgs.nixlore.dev>
In-Reply-To: <473299@nixpkgs.nixlore.dev>
References: <473299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473299#issuecomment-3691397152
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I know, for some reasons, `pkgsTargetTarget` is not empty, but `targetPackages` is, and `pkgsLLVM.pkgsTargetTarget` is also empty.
