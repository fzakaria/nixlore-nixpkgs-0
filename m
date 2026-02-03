From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: ignore unused_assignments warnings in libflux dependency
Date: Tue, 03 Feb 2026 02:12:33 +0000
Message-ID: <485941.c3838486095@nixpkgs.nixlore.dev>
In-Reply-To: <485941@nixpkgs.nixlore.dev>
References: <485941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485941#issuecomment-3838486095
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, i was just looking into this when i discovered your PR :)

(as well as #486196 :D)

Not quite sure what changed that this is broken now.

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.influxdb.x86_64-linux

https://hydra.nixos.org/build/319733916
https://hydra.nixos.org/build/320474978
