From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 04 Apr 2026 13:56:28 +0000
Message-ID: <506597.c4187153422@nixpkgs.nixlore.dev>
In-Reply-To: <506597@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#issuecomment-4187153422
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit lint fail seems to be caused by modifications to `lib/customization.nix`. `doc:` should be valid: https://github.com/NixOS/nixpkgs/tree/master/doc#commit-conventions
