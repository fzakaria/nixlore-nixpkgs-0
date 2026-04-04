From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winbox4: no desktop icon
Date: Sat, 04 Apr 2026 18:52:13 +0000
Message-ID: <506556.c4187576617@nixpkgs.nixlore.dev>
In-Reply-To: <506556@nixpkgs.nixlore.dev>
References: <506556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506556#issuecomment-4187576617
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related to #497432 and #428824. This is kind of in limbo until things get patched. Because of how the spec works, even before the move to hicolor/apps this would be broken for some people since $out/share/pixmaps isn't supported officially.
