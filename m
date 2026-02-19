From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Thu, 19 Feb 2026 22:07:06 +0000
Message-ID: <487595.c3930407891@nixpkgs.nixlore.dev>
In-Reply-To: <487595@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#issuecomment-3930407891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we not put this into linphonePackages? linphone is just an alias to linphonePackages.linphone-desktop which now makes this rather confusing. I think we should put this at linphonePackages.linphone-desktop-bin.
