From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored Chromium/Electron versions
Date: Sun, 20 Sep 2026 00:13:57 +0000
Message-ID: <559231.c5746331529@nixpkgs.nixlore.dev>
In-Reply-To: <559231@nixpkgs.nixlore.dev>
References: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231#issuecomment-5746331529
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a snap application - how does one "devendor electron" for a snap application?

@coreyoconnor I think it means to use our system Electron to run the `app.asar` from the original application
