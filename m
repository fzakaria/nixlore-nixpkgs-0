From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Mon, 24 Nov 2025 15:50:02 +0000
Message-ID: <464392.c3571491328@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3571491328
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a 3080 with proprietary drivers and open source kernel modules. `services.upower.enable` is forced to false, and `enviroment.cosmic.excludedPackages` is set to an empty array.
