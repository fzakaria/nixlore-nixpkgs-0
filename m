From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio: Cannot access home
Date: Tue, 22 Jul 2025 06:00:01 +0000
Message-ID: <427328.c3101187775@nixpkgs.nixlore.dev>
In-Reply-To: <427328@nixpkgs.nixlore.dev>
References: <427328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427328#issuecomment-3101187775
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some playing around, this seems to be a problem with Android Studio not with nixpkgs. It seems Android Studio doesn't play nicely with subvolumes with bcachefs.
