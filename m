From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Sun, 17 Aug 2025 21:42:37 +0000
Message-ID: <433252.c3194670806@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3194670806
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed Darwin issue with this:

https://github.com/NixOS/nixpkgs/blob/7b19ae99d4c9535f55263f49ab4b6546be8f22e2/pkgs/by-name/op/opencascade-occt/package.nix#L64-L65
