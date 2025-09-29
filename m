From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wivrn: Bad user service file generated
Date: Mon, 29 Sep 2025 15:48:42 +0000
Message-ID: <447205.c3347777008@nixpkgs.nixlore.dev>
In-Reply-To: <447205@nixpkgs.nixlore.dev>
References: <447205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447205#issuecomment-3347777008
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that you used the "nv1" codec. This is not a valid config option, did you mean av1? https://github.com/WiVRn/WiVRn/blob/master/docs/configuration.md#codec
