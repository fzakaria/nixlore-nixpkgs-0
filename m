From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 23:12:37 +0000
Message-ID: <446307.c4130422537@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130422537
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait a minute. I added `--service-type=exec` and the auto completion seems to work as expected.
If I login as `nixos` in the virtual machine, I'm getting the expected auto-completion:

https://github.com/user-attachments/assets/cb13e171-e59b-4bb7-8ec2-80fd17dcd7e8
