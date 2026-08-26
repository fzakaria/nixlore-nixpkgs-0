From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: app bundle cannot access its profile when launched through LaunchServices on macOS 27
Date: Wed, 26 Aug 2026 02:34:26 +0000
Message-ID: <541861.c5419781612@nixpkgs.nixlore.dev>
In-Reply-To: <541861@nixpkgs.nixlore.dev>
References: <541861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541861#issuecomment-5419781612
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details about why it fails at: https://wojciechregula.blog/post/golden-gate-appdata-protection/

I am looking into fixing this for Firefox in https://github.com/NixOS/nixpkgs/issues/535123 I suspect Brave will need a similar fix (will post details in Firefox issue in next days). This is heads-up to monitor Firefox issue for a path to a solution.
