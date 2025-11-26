From: "camuward" <camuward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86plus: 7.20 -> 8.00
Date: Wed, 26 Nov 2025 20:48:13 +0000
Message-ID: <464539.c3583166414@nixpkgs.nixlore.dev>
In-Reply-To: <464539@nixpkgs.nixlore.dev>
References: <464539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464539#issuecomment-3583166414
X-GitHub-Login: camuward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 this causes a build failure when generating an isoImage; i assume these need to be updated to reflect the new binary? https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3Anixos%2Fmodules%2Finstaller%2Fcd-dvd%2Fiso-image.nix+memtest.bin&type=code
