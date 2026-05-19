From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Tue, 19 May 2026 09:13:06 +0000
Message-ID: <517946.c4486223102@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4486223102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.narwhals` fails some test now
  https://hydra.nixos.org/build/329155683/nixlog/2/tail
  (not critical I guess, but a few hundred jobs depend on it)
  maintainer: @fabaff
  https://github.com/NixOS/nixpkgs/pull/521951
