From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: General comments
Date: Tue, 24 Feb 2026 23:59:29 +0000
Message-ID: <493088.c3955427258@nixpkgs.nixlore.dev>
In-Reply-To: <493088@nixpkgs.nixlore.dev>
References: <493088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493088#issuecomment-3955427258
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> YUZU_USE_QT_MULTIMEDIA is not functional for Qt 6 and we will eventually remove it upstream

Someone opened up a PR to bring it up for Qt 6: https://git.eden-emu.dev/eden-emu/eden/pulls/3630

It probably will not reach 0.2.0. I think you can just keep it for now since it's likely to make it into the next release
