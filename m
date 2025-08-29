From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: fix cuda problem
Date: Fri, 29 Aug 2025 14:28:03 +0000
Message-ID: <438247.c3237229822@nixpkgs.nixlore.dev>
In-Reply-To: <438247@nixpkgs.nixlore.dev>
References: <438247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438247#issuecomment-3237229822
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 That mean some packages using ffmpeg all need something like this PR to work with cuda

Maybe there is a way to patch this in code rather environment variables, which can have other unwanted side-effects.
