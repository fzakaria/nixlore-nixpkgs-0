From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: crash on startup when using gpu
Date: Fri, 07 Nov 2025 16:24:34 +0000
Message-ID: <459481.c3503505647@nixpkgs.nixlore.dev>
In-Reply-To: <459481@nixpkgs.nixlore.dev>
References: <459481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459481#issuecomment-3503505647
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it does work when I use `signal-desktop --ozone-platform=x11`.

This thread mentions that this issue might be fixed in v7.78.0. https://github.com/signalapp/Signal-Desktop/issues/7507
