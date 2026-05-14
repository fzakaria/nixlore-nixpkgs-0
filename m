From: "any1here" <any1here@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Thu, 14 May 2026 21:15:12 +0000
Message-ID: <518061.c4454800048@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4454800048
X-GitHub-Login: any1here
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hythera This was due to https://codeberg.org/librewolf/settings/pulls/130 and intended

https://github.com/greeeen-dev/natsumi-browser/issues/251#issuecomment-3902513271 has the steps for users to disable the sandbox. I wouldn't recommend reversing this and disabling it for everyone by default.

Edit: Seems like this file isn't even included in the non bin version
