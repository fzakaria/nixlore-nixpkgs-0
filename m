From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Thu, 16 Jul 2026 05:42:35 +0000
Message-ID: <541855.c4988599921@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-4988599921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation also already disables one test, but I can't reproduce that failure either.
The only idea I have for is disabling all tests but I'd really like to know why they fail.
