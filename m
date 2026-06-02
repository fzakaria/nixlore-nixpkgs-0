From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: restrict chown /etc/wpa_supplicant scope
Date: Tue, 02 Jun 2026 15:03:48 +0000
Message-ID: <527135.c4603744707@nixpkgs.nixlore.dev>
In-Reply-To: <527135@nixpkgs.nixlore.dev>
References: <527135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527135#issuecomment-4603744707
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the test I had Claude write in https://github.com/NixOS/nixpkgs/commit/597ce415ffbdb0540390fefb464b0bd05dcc743b passes with this change. (Feel free to add it to this PR if it seems useful, but I'm not super opinionated on whether a regression here is likely enough to be worth it.)
