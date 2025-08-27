From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: 1.4.1 -> 1.4.5; add update script
Date: Wed, 27 Aug 2025 20:17:03 +0000
Message-ID: <437372.rc2305209429@nixpkgs.nixlore.dev>
In-Reply-To: <437372.rc2303853510@nixpkgs.nixlore.dev>
References: <437372@nixpkgs.nixlore.dev> <437372.rc2303853510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437372#discussion_r2305209429
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/update.rb b/pkgs/by-name/ap/apkeditor/update.rb

I see. I used Ruby because I am more familiar with it, and this update script is a bit complex so I'd like to use an advanced scripting language instead of shell script. Rewriting it in shell script shouldn't be too hard, though, if it is necessary.
