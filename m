From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter: 0.25.0 -> 0.25.1
Date: Fri, 22 Aug 2025 16:38:22 +0000
Message-ID: <431280.r3145140251@nixpkgs.nixlore.dev>
In-Reply-To: <431280@nixpkgs.nixlore.dev>
References: <431280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431280#pullrequestreview-3145140251
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Needed for https://github.com/NixOS/nixpkgs/pull/435923

The number of rev dep failures is a little concerning, but i suppose this update needs to happen eventually so there is little we can do to avoid this. And some might have been broken before, though admittedly i did not check which.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
