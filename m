From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Thu, 11 Jun 2026 13:39:43 +0000
Message-ID: <530025.c4681174959@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-4681174959
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test whether these plugin versions are compatible with NetBox 4.6? Some plugins have newer releases, we may need to upgrade certain plugins for netbox_4_6.

I've tested the plugins that I use (netbox-dns, netbox-custom-objects, netbox-documents). I don't really have the capability to test the others but I checked that they all build. It may take a few days but I'll check the plugins documentation to see if there are any updates required.
