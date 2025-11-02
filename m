From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: explicitly set IPv6AcceptRA=yes on networking.useDHCP = true
Date: Sun, 02 Nov 2025 07:06:57 +0000
Message-ID: <457644.c3477515018@nixpkgs.nixlore.dev>
In-Reply-To: <457644@nixpkgs.nixlore.dev>
References: <457644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457644#issuecomment-3477515018
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I like this. This seems more like a complaint with the systemd defaults than with any choice NixOS has made. I'd *much* rather stick to systemd defaults and get upstream to fix any grievance we have here.
