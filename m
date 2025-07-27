From: "tombh" <tombh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tattoy: init at 0.1.8
Date: Sun, 27 Jul 2025 15:08:19 +0000
Message-ID: <428828.c3124482449@nixpkgs.nixlore.dev>
In-Reply-To: <428828@nixpkgs.nixlore.dev>
References: <428828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428828#issuecomment-3124482449
X-GitHub-Login: tombh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm the creator of Tattoy and am to happy help however I can.

I suspect disabling the end to end tests will have to be done, as I've even added GPU tests recently that require a software GPU (`lavapipe`) to pass on CI. But if you think it's possible then let me know if there's anything that makes that easier for you.
