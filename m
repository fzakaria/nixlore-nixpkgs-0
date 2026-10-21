From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi_call: install module through modules_install
Date: Wed, 21 Oct 2026 18:31:03 +0000
Message-ID: <575394.c6323531170@nixpkgs.nixlore.dev>
In-Reply-To: <575394@nixpkgs.nixlore.dev>
References: <575394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575394#issuecomment-6323531170
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I figured it out
(tbh I have no idea how I spent 3 hours on this not being able to read that installphase changed to postinstall (Im blind))

anyway can confirm that this works with kernel 7.3 at least
