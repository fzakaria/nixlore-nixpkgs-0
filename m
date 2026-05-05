From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.kvmgt: module docstrings don't specify what to set on the host & the guest
Date: Tue, 05 May 2026 15:58:32 +0000
Message-ID: <516891.c4380924546@nixpkgs.nixlore.dev>
In-Reply-To: <516891@nixpkgs.nixlore.dev>
References: <516891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516891#issuecomment-4380924546
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A blast from the past. Anyway Intel GVT-g is pretty much abandoned for newer hardware but for old iGPUs I am fairly confident it is on the host and not the guest (because I recall using it for Windows - so anything NixOS related can't be set to begin with).
