From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxcom-extended: init at 8.7.1; openxcom: update, modernize
Date: Sun, 18 Oct 2026 18:47:52 +0000
Message-ID: <575042.c6253732239@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042#issuecomment-6253732239
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question: on darwin if you try to launch the game without the game files the screen is completely black. Looks like the text is black on a black background, I fixed it but I do wonder if linux also reproduces this.

I will post a diff here after I test it properly on darwin, but I'd like to know if that specific bug is darwin-only.
