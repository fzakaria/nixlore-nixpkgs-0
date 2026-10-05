From: "fqidz" <fqidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Mon, 05 Oct 2026 17:58:51 +0000
Message-ID: <568903.c6000121320@nixpkgs.nixlore.dev>
In-Reply-To: <568903@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#issuecomment-6000121320
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews @pancaek!

About the missing libs, there doesn't seem to be any problems from my usage and testing (creating .lrc subtitles for music). Though, there are missing features that require external downloads like AI models for ocr, spellcheck, subtitle alignment, and such. I'm not sure if we should include packaging those too?
