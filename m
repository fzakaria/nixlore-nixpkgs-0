From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.*: Fix missing rust makefile
Date: Fri, 20 Mar 2026 12:16:32 +0000
Message-ID: <501611.c4097610979@nixpkgs.nixlore.dev>
In-Reply-To: <501611@nixpkgs.nixlore.dev>
References: <501611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501611#issuecomment-4097610979
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forget to set fix patch has optional if withRust is enabled
