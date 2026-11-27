From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 17:38:16 +0000
Message-ID: <594271.c7224624632@nixpkgs.nixlore.dev>
In-Reply-To: <594271@nixpkgs.nixlore.dev>
References: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271#issuecomment-7224624632
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah I am using dbus-broker

edit: well, the default is broker anyway https://search.nixos.org/options?channel=unstable&query=services.dbus.implementation , and I haven't touched this option

edit 2: i tried setting it to dbus instead which didn't help
