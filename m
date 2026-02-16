From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: fix static config file, remove envsubst, add default dynamic.dir
Date: Mon, 16 Feb 2026 01:14:34 +0000
Message-ID: <490814.c3905930713@nixpkgs.nixlore.dev>
In-Reply-To: <490814@nixpkgs.nixlore.dev>
References: <490814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490814#issuecomment-3905930713
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `envsubst` in the ExecStartPre did not work :(

How so? I can't help with a solution if I don't know the problem. Did the unit fail? Did the environment variables not apply correctly? What was the configuration used?
