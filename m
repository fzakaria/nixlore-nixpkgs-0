From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: fix permissions on pcscd user
Date: Sat, 09 May 2026 21:43:31 +0000
Message-ID: <501325.c4413738479@nixpkgs.nixlore.dev>
In-Reply-To: <501325@nixpkgs.nixlore.dev>
References: <501325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501325#issuecomment-4413738479
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue specific to my system. I seem to have assigned all usb devices to a group `usb` and forgotten about it.
