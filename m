From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rtl-sdr-*: add dev output
Date: Thu, 28 Aug 2025 20:50:34 +0000
Message-ID: <437733.c3234899802@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733#issuecomment-3234899802
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review has an error at end with `/nix/store/8b2yfp16zbvry0732bfqdk556y50yp6m-check-pkg-config-rtl-sdr-blog: line 1: librtlsdr: command not found`:
> 
> ```
> 
> ```

Where does this check come from? I don't see it in `pkgs/applications/radio/rtl-sdr/default.nix`
