From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.26.0 -> 1.27.1
Date: Tue, 14 Jul 2026 20:39:46 +0000
Message-ID: <541892.c4973785050@nixpkgs.nixlore.dev>
In-Reply-To: <541892@nixpkgs.nixlore.dev>
References: <541892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541892#issuecomment-4973785050
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still running `nixpkgs-review` on this, which will take a while due to LibreOffice, LibreWolf, Firefox and few big ones.

So far only a few seemingly unrelated test failures, mostly Python packages, as well as some Darwin link failures that are likely due to the recent linker hardening.
