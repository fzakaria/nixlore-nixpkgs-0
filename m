From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.breeze: split out lib and bin outputs
Date: Fri, 23 Jan 2026 07:34:34 +0000
Message-ID: <482454.c3788783605@nixpkgs.nixlore.dev>
In-Reply-To: <482454@nixpkgs.nixlore.dev>
References: <482454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482454#issuecomment-3788783605
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically it doesn't but I'm not sure about this change at all... It feels weird to do this kind of split and then maintain it going forward. I would definitely take the first commit to staging.
