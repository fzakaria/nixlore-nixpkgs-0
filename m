From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] pnpm_8, pnpm_9: mark insecure
Date: Mon, 13 Jul 2026 09:53:44 +0000
Message-ID: <536106.c4956687048@nixpkgs.nixlore.dev>
In-Reply-To: <536106@nixpkgs.nixlore.dev>
References: <536106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536106#issuecomment-4956687048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I subtract `nixpkgs.typst*`, there's only 86 `nixpkgs.*` jobs dropped in that Hydra eval.
