From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Wed, 03 Dec 2025 20:11:50 +0000
Message-ID: <465963.c3608649962@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3608649962
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it also be possible to add a NixOS test for cockpit-zfs and set it at passthru.tests? I think it would be nice to be able to automatically test cockpit-zfs on cockpit updates.
> 
> 
> 
> I think this enters scope creep territory. IMO that can be a follow up.

Alright. I'll follow up in a separate PR to add tests for it, and also for the cockpit-{files,machines,podman} once I update that PR as well.
