From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add soft-reboot.target and systemd-soft-reboot.service
Date: Thu, 14 May 2026 01:17:36 +0000
Message-ID: <514100.c4446497537@nixpkgs.nixlore.dev>
In-Reply-To: <514100@nixpkgs.nixlore.dev>
References: <514100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514100#issuecomment-4446497537
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and switching still can be done by first using switch and then using soft-reboot, so I personally think it's kinda better to just merge it and track the problem of boot + soft-reboot not working in a separate pr/issue, as it already does what most would most likely use it for.
