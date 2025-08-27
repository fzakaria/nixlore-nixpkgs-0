From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 16:11:31 +0000
Message-ID: <435930.rc2304522690@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304411318@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304411318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304522690
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix

@philiptaron since this is my first contribution to Nix I wanted to start slow, but definetely want to follow up in address other issues related to Nextcloud since it does not seem to work very reliable yet. Sha256 is not even mentioned on Nextcloud APP store anymore, this is why I choose to start with Sha512.. This even had 0 tests.

Soon I will check your code and try to incorporate then. Thank you very much for the great support!
