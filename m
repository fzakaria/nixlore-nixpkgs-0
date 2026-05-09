From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Auto rotate screen does not work
Date: Sat, 09 May 2026 21:25:45 +0000
Message-ID: <518448.c4413706608@nixpkgs.nixlore.dev>
In-Reply-To: <518448@nixpkgs.nixlore.dev>
References: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448#issuecomment-4413706608
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting. Can you try watching the signals from iio-sensor-proxy with `busctl monitor`?
