From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nvbandwidth: init at 0.9
Date: Thu, 30 Apr 2026 16:03:15 +0000
Message-ID: <514881.c4354067894@nixpkgs.nixlore.dev>
In-Reply-To: <514881@nixpkgs.nixlore.dev>
References: <514881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514881#issuecomment-4354067894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip @ConnorBaker. I little cmake change and it's now building without needing to set `LD_FLAGS`.
