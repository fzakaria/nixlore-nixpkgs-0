From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Declared folders aren't added
Date: Thu, 24 Jul 2025 12:59:38 +0000
Message-ID: <427756.c3113380935@nixpkgs.nixlore.dev>
In-Reply-To: <427756@nixpkgs.nixlore.dev>
References: <427756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427756#issuecomment-3113380935
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share the xml that gets generated for the folder at `${dataDir}/.config/syncthing/config.xml`. 
And potentially any errors from: `syncthing-init.service` and `syncthing.service`
