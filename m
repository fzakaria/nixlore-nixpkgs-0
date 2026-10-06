From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Tue, 06 Oct 2026 03:12:03 +0000
Message-ID: <559244.c6008561132@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-6008561132
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read into the NvPCR situation now and ugh. There's several things that should be better here, some in systemd and some in lanzaboote. The condition that @r-vdp suggested is a stop-gap, but I guess lanzaboote can worry about fixing NvPCRs some better way later.
