From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add extraArgs for wpa_supplicant
Date: Wed, 11 Nov 2026 07:22:13 +0000
Message-ID: <585389.c6789731128@nixpkgs.nixlore.dev>
In-Reply-To: <585389@nixpkgs.nixlore.dev>
References: <585389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585389#issuecomment-6789731128
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

making the existing options alias `networking.wireless.wpaSupplicant` would be sensible - wouldn't break everything immediately and can todo removing into after 26.11
