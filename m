From: "any1here" <any1here@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 17:06:26 +0000
Message-ID: <518061.c4733194037@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4733194037
X-GitHub-Login: any1here
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi I wasn't suggesting adding it to `channel-prefs.js`, I just wanted to make sure you are at the right place :sweat_smile:

So what is the exact problem? When you add `pref("general.config.sandbox_enabled", false);` to `local-settings.js`, does it not apply when looking in `about:config`?
