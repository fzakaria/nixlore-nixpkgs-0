From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.browser-mod: init at 2.7.4
Date: Sun, 01 Mar 2026 02:32:36 +0000
Message-ID: <492233.r3871134405@nixpkgs.nixlore.dev>
In-Reply-To: <492233@nixpkgs.nixlore.dev>
References: <492233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492233#pullrequestreview-3871134405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add
```nix
meta.changelog = "https://github.com/thomasloven/hass-browser_mod/releases/tag/${src.tag}";
