From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Sun, 09 Nov 2025 21:50:37 +0000
Message-ID: <459902.c3508868421@nixpkgs.nixlore.dev>
In-Reply-To: <459902@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#issuecomment-3508868421
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l1npengtul The standalone doesn't open the gui on my machine either, but I was hoping that was a fluke on my machine.
It does create jack ports however.
@zsliu98 Do you have any idea why the GUI of the standalone doesn't open, based on the build logs or the pkg inputs?

Maybe I should restrict the builds to just the VST3 and the LV2.
@l1npengtul Do those work for you?
