From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: xslt rendering broken, gives white (blank) page
Date: Tue, 05 Aug 2025 16:14:47 +0000
Message-ID: <430666.c3155777642@nixpkgs.nixlore.dev>
In-Reply-To: <430666@nixpkgs.nixlore.dev>
References: <430666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430666#issuecomment-3155777642
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out no, the current `staging-next` cycle won't fix this.
Using the vendored versions does, but that's hardly a fix.

Will need to do some more testing.
