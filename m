From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: no audio
Date: Wed, 21 Jan 2026 01:47:43 +0000
Message-ID: <477714.c3775741454@nixpkgs.nixlore.dev>
In-Reply-To: <477714@nixpkgs.nixlore.dev>
References: <477714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477714#issuecomment-3775741454
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I was misremembering. Yeah the sink is created by default when a client connects, but does not mean it is selected by default. Could you see if `pwvucontrol` sees it? It's what I use to control my sounds and WiVRn shows up in there.

https://github.com/user-attachments/assets/6a38360f-1dab-4755-818c-cdab266b31cc
