From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 31 Aug 2026 09:02:39 +0000
Message-ID: <558246.c5476137755@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5476137755
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PCIE_CADENCE_DEBUGFS` adds some debugfs nodes that show link training status and such, it could be useful on hardware that uses that IP, most common probably being Cix P1.
