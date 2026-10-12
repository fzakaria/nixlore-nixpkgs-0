From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Mon, 12 Oct 2026 09:18:35 +0000
Message-ID: <571336.c6121328013@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6121328013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this update apparently broke build on darwin:
https://hydra.nixos.org/job/nixpkgs/unstable/mold-unwrapped.aarch64-darwin
