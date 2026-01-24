From: "iWisp360" <iWisp360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonoid: 0.3.10 -> 0.3.21
Date: Sat, 24 Jan 2026 16:40:59 +0000
Message-ID: <482745.c3795040507@nixpkgs.nixlore.dev>
In-Reply-To: <482745@nixpkgs.nixlore.dev>
References: <482745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482745#issuecomment-3795040507
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @iWisp360, can you run [`treefmt`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#formatting) on the file and commit the changes as an amendment? If my aarch64 build succeeds, everything else looks good, thanks!

`$ nix run nixpkgs#treefmt -- harmonoid-nix/package.nix` 
traversed 1 files
emitted 1 files for processing
formatted 1 files (0 changed) in 36ms
