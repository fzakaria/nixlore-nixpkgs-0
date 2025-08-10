From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: allow more things to be disabled"
Date: Sun, 10 Aug 2025 20:35:25 +0000
Message-ID: <432616.c3172876495@nixpkgs.nixlore.dev>
In-Reply-To: <432616@nixpkgs.nixlore.dev>
References: <432616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432616#issuecomment-3172876495
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you )
```
Version changes:
[C+]  #01  acl              2.3.2, 2.3.2-bin -> 2.3.2, 2.3.2-bin, 2.3.2-doc, 2.3.2-man
[C+]  #02  attr             2.5.2 -> 2.5.2, 2.5.2-bin, 2.5.2-doc, 2.5.2-man
[C*]  #03  bind             9.20.11-dnsutils, 9.20.11-lib, 9.20.11-man -> 9.20.11-dnsutils, 9.20.11-host, 9.20.11-lib, 9.20.11-man
[C+]  #04  curl             8.14.1, 8.14.1-bin -> 8.14.1, 8.14.1-bin, 8.14.1-man
[C+]  #05  diffutils        3.12 -> 3.12, 3.12-info
[C+]  #06  findutils        4.10.0 -> 4.10.0, 4.10.0-info
[C+]  #07  gawk             5.3.2, 5.3.2-man -> 5.3.2, 5.3.2-info, 5.3.2-man
[C+]  #08  gnugrep          3.12 -> 3.12, 3.12-info
[C+]  #09  gnused           4.9 -> 4.9, 4.9-info
[C+]  #10  gnutar           1.35 -> 1.35, 1.35-info
[C+]  #11  gzip             1.14, 1.14-man -> 1.14, 1.14-info, 1.14-man
[C+]  #12  libcap           2.76, 2.76-lib -> 2.76, 2.76-doc, 2.76-lib, 2.76-man
[D.]  #13  nixos-system-a7  25.11.20250810.e132761 -> 25.11.20250810.e9b0a51
[C+]  #14  util-linux       2.41-bin, 2.41-lib, 2.41-login, 2.41-mount, 2.41-swap -> 2.41-bin, 2.41-lib, 2.41-login, 2.41-man, 2.41-mount, 2.41-swap
[C+]  #15  xz               5.8.1, 5.8.1-bin, 5.8.1-dev, 5.8.1-man -> 5.8.1, 5.8.1-bin, 5.8.1-dev, 5.8.1-doc, 5.8.1-man
[C+]  #16  zstd             1.5.7, 1.5.7-bin, 1.5.7-dev -> 1.5.7, 1.5.7-bin, 1.5.7-dev, 1.5.7-man
Selection state changes:
[C+]  #01  bzip2             1.0.8, 1.0.8-bin, 1.0.8-dev, 1.0.8-man
[C+]  #02  getent-glibc      2.40-66
[C+]  #03  glibc             2.40-66, 2.40-66-bin, 2.40-66-dev, 2.40-66-getent
[C+]  #04  hostname-debian   3.25, 3.25-man
[C+]  #05  iproute2          6.15.0
[C+]  #06  iputils           20250605
[C+]  #07  ncurses           6.5, 6.5-dev, 6.5-man
[C+]  #08  procps            4.0.4
[C-]  #09  wezterm-terminfo  <none>
[C+]  #10  which             2.23
Added packages:
[A.]  #1  append-initrd-secrets  <none>
[A+]  #2  coreutils-full         9.7, 9.7-info
[A+]  #3  cpio                   2.15
[A.]  #4  ed                     1.21.1
[A+]  #5  mkpasswd               5.6.4
[A+]  #6  patch                  2.8
[A+]  #7  time                   1.9
```
