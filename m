From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gits: init at 0.1.0
Date: Thu, 14 May 2026 08:35:06 +0000
Message-ID: <520033.r4288514085@nixpkgs.nixlore.dev>
In-Reply-To: <520033@nixpkgs.nixlore.dev>
References: <520033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520033#pullrequestreview-4288514085
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't wanna offend you, but the project seems quite immature, as you began developing the program two weeks ago, and I am not sure whether it will have enough users to have it in the nixpkgs repo. There is a cost to adding a package, specifically maintaining, which you seem to volunteer to handle, and CI, building and caching binaries.

Shouldn't this maybe rather be published in the [Nix User Repository (NUR)](https://github.com/nix-community/nur)?

_Note that this comment is based on [pkgs/README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)._
