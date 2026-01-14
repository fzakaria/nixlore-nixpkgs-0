From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Wed, 14 Jan 2026 15:38:20 +0000
Message-ID: <474644.c3750147077@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3750147077
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if the desktop icon works now? I switched to copyDesktopItems.

Is it working for you? Not seeing it.

There's an `icon.png` in the output, yet the .desktop file seems to expect a file called `element`?
