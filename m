From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_immich_1.138.1_=E2=86=92_1.140.1?=
Date: Tue, 26 Aug 2025 15:02:06 +0000
Message-ID: <436076.c3224553367@nixpkgs.nixlore.dev>
In-Reply-To: <436076@nixpkgs.nixlore.dev>
References: <436076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436076#issuecomment-3224553367
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmertex have a look at filebrowser [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fi/filebrowser/package.nix) , i am using `buildNpmPackage`  to build the pnpm package.  I looked at [nix-update](https://github.com/Mic92/nix-update/blob/main/tests/testpkgs/pnpm.nix) tests for pnpm packaging for filebrowser.
