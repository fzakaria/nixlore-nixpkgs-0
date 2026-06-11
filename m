From: "vin-rossi" <vin-rossi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Thu, 11 Jun 2026 15:13:58 +0000
Message-ID: <525919.c4682068443@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4682068443
X-GitHub-Login: vin-rossi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got these same warnings on my system after updating to Zokor. and as a result, I boot to a black screen with a white underscore. My current "fix" is just using sddm instead of gdm.
