From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 30 Jun 2026 21:36:58 +0000
Message-ID: <537108.c4848116212@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-4848116212
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my only concern is dealing with the fallout. I might try and do some form of spot check of major non-leaf packages that blow up because of this.
