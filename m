From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.3 -> 1.1.4
Date: Mon, 09 Nov 2026 14:01:51 +0000
Message-ID: <568665.c6741932073@nixpkgs.nixlore.dev>
In-Reply-To: <568665@nixpkgs.nixlore.dev>
References: <568665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568665#issuecomment-6741932073
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't really tested the package in depth, to be honest. The PR cropped up in a list of seemingly forgotten backports somewhere. I didn't realize that FreeCAD would be this sensitive to unrelated incompatibilities, my bad.

I'll try to look into this in more detail later today, will probably create a revert PR depending on what I find.
