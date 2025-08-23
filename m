From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 01.10.02.76 -> 02.02.00.85
Date: Sat, 23 Aug 2025 18:24:08 +0000
Message-ID: <427468.c3217241537@nixpkgs.nixlore.dev>
In-Reply-To: <427468@nixpkgs.nixlore.dev>
References: <427468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427468#issuecomment-3217241537
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried a few times but compiling with 16G of ram quickly runs into oom issues. Tried limiting it with systemd slices and the --max-jobs and --cores options for nix but no dice. I don't think it's specific to this package, but if you have any other ways to limit the job count or limit memory I'd be happy to try again.

Hi,

For this app & orca have up to 128 Gb RAM.

Best Regards
