From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: add libdrm to the wrapper to fix GPU stats on AMD GPUs
Date: Wed, 03 Sep 2025 08:50:54 +0000
Message-ID: <439782.c3248294612@nixpkgs.nixlore.dev>
In-Reply-To: <439782@nixpkgs.nixlore.dev>
References: <439782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439782#issuecomment-3248294612
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this fixes the issue:
- https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3248281633
- https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3248291096
