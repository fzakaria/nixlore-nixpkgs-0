From: "willful759" <willful759@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita-unwrapped: 6.0.0 -> 6.0.1
Date: Tue, 05 May 2026 22:24:19 +0000
Message-ID: <509334.c4383609870@nixpkgs.nixlore.dev>
In-Reply-To: <509334@nixpkgs.nixlore.dev>
References: <509334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509334#issuecomment-4383609870
X-GitHub-Login: willful759
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pitching in that this would be a pretty useful update since copy pasting animation key frames is currently broken on 6.0.0 and it was fixed on 6.0.1.

https://krita.org/en/posts/2026/krita-5.3.1-released/

This actually affects more than just copying and it prevents you from doing simple actions like moving keyframes around, which makes animating borderline unusable (at least without a lot of complicated hoops and extra manual labor).

Not only does the update to 6.0.1 fix this issue, it allows me to move keyframes around freely in wayland, something I wasn't able to do in 5.x.x
