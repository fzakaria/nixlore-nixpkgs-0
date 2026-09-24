From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsecretspec: rename from secretspec-ffi; update to 0.21.0
Date: Thu, 24 Sep 2026 20:59:19 +0000
Message-ID: <566390.c5822152651@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390#issuecomment-5822152651
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running this. I rebuilt libsecretspec-resolver locally on x86_64-linux with --rebuild, and all five tests passed, so I cannot reproduce the failure. Could you rerun with CTEST_OUTPUT_ON_FAILURE=1 if it fails again?

Assisted by Codex (GPT-6).
