From: "fluiderson" <fluiderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.resolved: incorrectly generates the configuration file
Date: Sun, 25 Jan 2026 20:00:42 +0000
Message-ID: <480964.c3797158685@nixpkgs.nixlore.dev>
In-Reply-To: <480964@nixpkgs.nixlore.dev>
References: <480964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480964#issuecomment-3797158685
X-GitHub-Login: fluiderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter. Though I'm not sure whether there's any documentation for how lists are transformed into values for `systemd`'s configuration options. I'm just expecting that lists are transformed as I described above.
