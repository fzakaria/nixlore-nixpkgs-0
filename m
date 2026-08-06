From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant.python3Packages.pytest-homeassistant-custom-component: fix e2e tests
Date: Thu, 06 Aug 2026 15:04:12 +0000
Message-ID: <549900.rc3729944231@nixpkgs.nixlore.dev>
In-Reply-To: <549900.r4876082691@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev> <549900.r4876082691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900#discussion_r3729944231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix

This will conflict with #549606.
