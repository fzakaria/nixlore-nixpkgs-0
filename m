From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: hdmi_cec component does not work
Date: Thu, 03 Sep 2026 01:38:17 +0000
Message-ID: <552855.c5518996356@nixpkgs.nixlore.dev>
In-Reply-To: <552855@nixpkgs.nixlore.dev>
References: <552855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552855#issuecomment-5518996356
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse @cpages @dschrempf @nvmd @minijackson @peterhoeg @fabaff, do you have any thoughts how to fix this? I have created PR to fix `home-assistant` systemd service access to cec devices. Next step would be to resolve `libcec` python bindings situation, but as I said above I'm not sure how to go about it.
