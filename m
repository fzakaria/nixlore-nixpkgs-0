From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-stable: NoSuchElementException
Date: Sun, 30 Aug 2026 13:46:17 +0000
Message-ID: <557751.c5469056371@nixpkgs.nixlore.dev>
In-Reply-To: <557751@nixpkgs.nixlore.dev>
References: <557751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557751#issuecomment-5469056371
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on Linux, I download the latest Hydra-build LibreOffice, «About» says 26.2.5.2, under a fresh user it launches fine. 

Maybe tell:
* full path to the executable including the hash part
* X.org or Wayland (I only use X.org); on Wayland, I think you can force it to go through XWayland to compare?
