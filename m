From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure gnome can find gdm gsettings schema
Date: Fri, 09 Oct 2026 09:58:29 +0000
Message-ID: <568876.c6078650288@nixpkgs.nixlore.dev>
In-Reply-To: <568876@nixpkgs.nixlore.dev>
References: <568876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568876#issuecomment-6078650288
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks and welcome to nixpkgs (🌟), but I went with https://github.com/NixOS/nixpkgs/pull/571973 since `services.desktopManager.gnome.sessionPath` is considered a last resort to solve these kinds of problems.

For future contributions, please note that "Follows the automation/AI policy" is not optional.
