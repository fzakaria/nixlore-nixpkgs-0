From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-headers: 5.84 -> 5.86
Date: Sat, 25 Apr 2026 12:44:43 +0000
Message-ID: <502061.c4319638611@nixpkgs.nixlore.dev>
In-Reply-To: <502061@nixpkgs.nixlore.dev>
References: <502061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502061#issuecomment-4319638611
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears `bluez-headers` version `5.86` has this issue [bluez/bluez#1896](https://github.com/bluez/bluez/issues/1896) resulting in zero output from `bluetoothctl` when calling from the cli.

should be fixed with #513361. thx
