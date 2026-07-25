From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: fix build
Date: Sat, 25 Jul 2026 20:38:40 +0000
Message-ID: <545722.c5080484474@nixpkgs.nixlore.dev>
In-Reply-To: <545722@nixpkgs.nixlore.dev>
References: <545722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545722#issuecomment-5080484474
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems like a regular debug message, so i'm not sure about the significance of executing this before executing systemd-nspawn

cc @jfly which originally added this
