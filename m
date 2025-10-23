From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: init at 2.2.1, python3Packages.wgpu-py: 0.23.0 -> 0.25.0
Date: Thu, 23 Oct 2025 20:51:08 +0000
Message-ID: <448620.c3439114149@nixpkgs.nixlore.dev>
In-Reply-To: <448620@nixpkgs.nixlore.dev>
References: <448620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448620#issuecomment-3439114149
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated note: wgpu-native doesn't seem to report its version, thus giving this log in wgpu-py:

> Expected wgpu-native version (25, 0, 2, 2) but got (0, 0, 0).

But that has to be fixed in the wgpu-native package, so really unrelated.
