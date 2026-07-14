From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: use icu78
Date: Tue, 14 Jul 2026 10:40:49 +0000
Message-ID: <537160.c4968263617@nixpkgs.nixlore.dev>
In-Reply-To: <537160@nixpkgs.nixlore.dev>
References: <537160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537160#issuecomment-4968263617
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We forgot that the problem has been backported to 26.05, too, e.g.:
https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.onlyoffice-documentserver.x86_64-linux
