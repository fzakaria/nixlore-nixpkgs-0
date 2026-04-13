From: "ToppDev" <ToppDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/containers: localAddress blocks gateway configuration (no internet in container)
Date: Mon, 13 Apr 2026 20:48:35 +0000
Message-ID: <509247.c4239532673@nixpkgs.nixlore.dev>
In-Reply-To: <509247@nixpkgs.nixlore.dev>
References: <509247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509247#issuecomment-4239532673
X-GitHub-Login: ToppDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, after switching to master i could reenable `localAddress` and delete the manual interface config. 

Thanks for your help @tomfitzhenry and @ElvishJerricco
