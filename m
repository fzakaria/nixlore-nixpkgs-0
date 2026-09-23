From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 23 Sep 2026 17:52:33 +0000
Message-ID: <557896.c5800033098@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5800033098
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5776a35d7a79 darwin.ICU: add Linux as a supported platform

It doesn't seem to build, though: https://hydra.nixos.org/build/346563481/step/3/log/tail
(just FYI, noticed among larger failures in terms of job count getting blocked)
