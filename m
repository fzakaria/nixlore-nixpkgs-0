From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored Chromium/Electron versions
Date: Wed, 09 Sep 2026 20:39:33 +0000
Message-ID: <559231.c5608410959@nixpkgs.nixlore.dev>
In-Reply-To: <559231@nixpkgs.nixlore.dev>
References: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231#issuecomment-5608410959
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an initial pass at unfree packages. Not all are correctly detected, and some use bwrap which makes it hard to tell what has the electron files.
