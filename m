From: "itpropro" <itpropro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.25 -> 1.0.35 (built from source)
Date: Tue, 04 Nov 2025 00:23:07 +0000
Message-ID: <457816.c3483176786@nixpkgs.nixlore.dev>
In-Reply-To: <457816@nixpkgs.nixlore.dev>
References: <457816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457816#issuecomment-3483176786
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for me, opencode is very broken after this build. The TUI doesn't recognize tabs, line breaks aren't working, the slash menu is not working etc.. Something seems to be wrong with hooking into the input. 
Tried it in multiple terminals and shells.
