From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Fri, 15 Aug 2025 19:45:37 +0000
Message-ID: <432704.r3124949141@nixpkgs.nixlore.dev>
In-Reply-To: <432704@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#pullrequestreview-3124949141
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Trying to build `nixosTests.systemd-initrd-simple`, it freezes immediately with `systemd[1]: Freezing execution.` Not sure why.
