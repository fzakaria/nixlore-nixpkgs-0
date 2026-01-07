From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: install udev rules
Date: Wed, 07 Jan 2026 22:42:52 +0000
Message-ID: <448261.c3721117644@nixpkgs.nixlore.dev>
In-Reply-To: <448261@nixpkgs.nixlore.dev>
References: <448261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448261#issuecomment-3721117644
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wentasah , I just found your PR after writing my own... Would you consider closing this one in favor of #477438? I patched some extra impure paths and tried to match the udev install script they provide.
