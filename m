From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-25.11] libraw: 0.21.4 -> 0.22.1
Date: Wed, 29 Apr 2026 14:14:44 +0000
Message-ID: <514063.c4344552031@nixpkgs.nixlore.dev>
In-Reply-To: <514063@nixpkgs.nixlore.dev>
References: <514063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514063#issuecomment-4344552031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... which also caused issues in practice:
https://github.com/ImageMagick/ImageMagick/issues/8524

so it's perhaps risky to backport to stable.
