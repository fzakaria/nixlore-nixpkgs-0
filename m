From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Sat, 28 Nov 2026 16:55:25 +0000
Message-ID: <558981.c7242617123@nixpkgs.nixlore.dev>
In-Reply-To: <558981@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#issuecomment-7242617123
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the changes from this PR are causing desktop notifications to show for printers added through `ensurePrinters` which is rather annoying.
