From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: 15.2 -> 15.3
Date: Wed, 08 Apr 2026 06:46:56 +0000
Message-ID: <507554.r4073240904@nixpkgs.nixlore.dev>
In-Reply-To: <507554@nixpkgs.nixlore.dev>
References: <507554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507554#pullrequestreview-4073240904
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/68d8aa3d661f0e6bd5862291b5bb263b2a6595c9/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11/X11/Plasma/Pulseaudio, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/68d8aa3d661f0e6bd5862291b5bb263b2a6595c9).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @SFrijters, [see above](https://github.com/NixOS/nixpkgs/pull/507554#issuecomment-4198160159)*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] trains are running
- [x] busses are running
- [x] ships are floating
- [x] planes are flying
- [x] background music is playing

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
