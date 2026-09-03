From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.planta: init at 1.3.1
Date: Thu, 03 Sep 2026 13:37:48 +0000
Message-ID: <559409.c5526649931@nixpkgs.nixlore.dev>
In-Reply-To: <559409@nixpkgs.nixlore.dev>
References: <559409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559409#issuecomment-5526649931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the manifest version is stuck at 0.0.0. Does it make sense to substitute that?

https://github.com/natekspencer/ha-planta/blob/d2f14c2800a5aeb25166ddf6618de50cac8129c0/custom_components/planta/manifest.json#L18
