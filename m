From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn
Date: Tue, 02 Sep 2025 01:36:35 +0000
Message-ID: <439299.c3243525585@nixpkgs.nixlore.dev>
In-Reply-To: <439299@nixpkgs.nixlore.dev>
References: <439299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439299#issuecomment-3243525585
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce. It builds perfectly for me (nixos-unstable branch)

```
...
stripping (with command strip and flags -S -p) in  /nix/store/1bpx9w0c1bg4ayf8b1yrv5ifjfakshc0-openvpn-2.6.14/lib /nix/store/1bpx9w0c1bg4ayf8b1yrv5ifjfakshc0-openvpn-2.6.14/libexec /nix/store/1bpx9w0c1bg4ayf8b1yrv5ifjfakshc0-openvpn-2.6.14/bin /nix/store/1bpx9w0c1bg4ayf8b1yrv5ifjfakshc0-openvpn-2.6.14/sbin
/nix/store/1bpx9w0c1bg4ayf8b1yrv5ifjfakshc0-openvpn-2.6.14
```
