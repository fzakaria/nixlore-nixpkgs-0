From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: VBoxManage list subcommands "hostonlyifs" and "bridgeifs" do not work
Date: Fri, 09 Jan 2026 12:07:09 +0000
Message-ID: <462312.c3728646305@nixpkgs.nixlore.dev>
In-Reply-To: <462312@nixpkgs.nixlore.dev>
References: <462312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462312#issuecomment-3728646305
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related https://github.com/RIPE-NCC/bgp-security-lab/issues/9
I think kvm support might be the cause of this error, I'll try after vbox without kvm support recompiled...
