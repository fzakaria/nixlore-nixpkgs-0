From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 22:07:31 +0000
Message-ID: <436806.c3221887114@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-3221887114
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this is my first pkg submission and I have this question in mind:
I have looked at some other pkgs that add `libpulseaudio` as the runtime library and realise they also do it for `alsa-lib` and `libjack2`. Does this make the package have wider support on systems that use different audio services? And do they have no effect for MacOS?
