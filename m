From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Nix fetcher fetchFromHuggingFace
Date: Fri, 03 Apr 2026 17:39:33 +0000
Message-ID: <506302.c4184437804@nixpkgs.nixlore.dev>
In-Reply-To: <506302@nixpkgs.nixlore.dev>
References: <506302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506302#issuecomment-4184437804
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In another test for `python3Packages.unsloth`, I did not use the wrapper and injected the path to the model instead: https://github.com/hoh/nixpkgs/commit/2d9e82799ae9e08feb58a58acac113c49f0126cc#diff-6d66035f7efd6110efe7829a298ea61811346dfdd1cc62b68295b36fb0b651afR38-R57
