From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr: 0.9-unstable-2026-02-08 -> 0.10
Date: Sun, 05 Apr 2026 15:19:09 +0000
Message-ID: <500969.c4189045623@nixpkgs.nixlore.dev>
In-Reply-To: <500969@nixpkgs.nixlore.dev>
References: <500969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500969#issuecomment-4189045623
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0001-python3Packages.apycula-fetchFromGitHub-fetchPypi.patch](https://github.com/user-attachments/files/26489341/0001-python3Packages.apycula-fetchFromGitHub-fetchPypi.patch)

This fixes the issue; apicula has to be fetched from PyPI since it includes files generated with proprietary tools.
