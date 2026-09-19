From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Sat, 19 Sep 2026 09:11:52 +0000
Message-ID: <535319.c5740689298@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5740689298
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok, hopefully it shoud be fixed now. Can you guys please try again?

Is working again. Thanks! ^^
```bash
reloading the following user units: dbus-broker.service
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: polkit.service
starting the following units: systemd-tmpfiles-resetup.service
the following new units were started: crowdsec-firewall-bouncer.service, crowdsec-register-traefik-bouncer.service, crowdsec.service
Done. The new configuration is /nix/store/m94167syxy3zva2b3l1361sbhjax19ln-nixos-system-l14m-server-1-26.05.20260916.4c78701
```
