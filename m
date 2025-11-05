From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium: 142.0.7444.59-1 fails to launch
Date: Wed, 05 Nov 2025 15:30:01 +0000
Message-ID: <458848.c3491904377@nixpkgs.nixlore.dev>
In-Reply-To: <458848@nixpkgs.nixlore.dev>
References: <458848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458848#issuecomment-3491904377
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this on sway (and @networkException on KDE).

Can you try running `chromium` or `ungoogled-chromium` with `--disable-gpu` and report back if that changes things?
