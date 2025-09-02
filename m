From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:59:53 +0000
Message-ID: <433252.rc2315109986@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315109986
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix

Just a nit in commit message: BOOL -> bool
otherwise LGTM, i will run nixpkgs-review on aarch64-darwin.
