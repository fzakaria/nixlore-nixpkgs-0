From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 06:52:26 +0000
Message-ID: <549398.c5188540983@nixpkgs.nixlore.dev>
In-Reply-To: <549398@nixpkgs.nixlore.dev>
References: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188540983
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case: I verified that this PR does indeed fix loading the ena module on the machine where I initially discovered the problem. Thank you very much for the cause investigation.
