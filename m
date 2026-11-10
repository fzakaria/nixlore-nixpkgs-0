From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/comfyui: add a writable Python path for custom-node dependencies
Date: Tue, 10 Nov 2026 14:33:49 +0000
Message-ID: <586039.c6770077959@nixpkgs.nixlore.dev>
In-Reply-To: <586039@nixpkgs.nixlore.dev>
References: <586039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586039#issuecomment-6770077959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That route does not cover packages missing from nixpkgs, nor Git dependencies in a node's requirements.txt

That will not be supported. Please quick and dirtily package things locally to get them into comfyui. Imperatively installing python packages is just a to deep rabbit hole.
