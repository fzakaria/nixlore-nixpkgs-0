From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezord: systemd unit crashes when device is not plugged in
Date: Sat, 07 Mar 2026 13:32:48 +0000
Message-ID: <434125.c4016533416@nixpkgs.nixlore.dev>
In-Reply-To: <434125@nixpkgs.nixlore.dev>
References: <434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434125#issuecomment-4016533416
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trezor does not change vendorID and productID between models. It is still the same.

Feel free to send the PR to trezord service.
