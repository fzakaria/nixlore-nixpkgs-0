From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Sun, 30 Aug 2026 05:03:29 +0000
Message-ID: <549709.c5466826487@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5466826487
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes my `esphome.service` to fail with
```
ERROR The built-in dashboard has been removed from ESPHome. Install and run ESPHome Device Builder instead:
  pip install esphome-device-builder
  esphome-device-builder
See https://github.com/esphome/device-builder for more information.
```
Can we add release notes for how to fix it?
