From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Sun, 29 Nov 2026 23:41:07 +0000
Message-ID: <578910.c7264647051@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-7264647051
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco if that is the case, i would think having a warning when lockdown=confidentiality is included would make more sense? the error given is quite obscure and hard to track down and having a eval warning would be better.
