From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.27.2 -> 1.27.3
Date: Tue, 26 May 2026 03:08:32 +0000
Message-ID: <524288.r4360165803@nixpkgs.nixlore.dev>
In-Reply-To: <524288@nixpkgs.nixlore.dev>
References: <524288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524288#pullrequestreview-4360165803
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
> /nix/store/bf1akjh8fhmsvbb5g12116apx4677v9b-shogihome-1.27.3/bin/shogihome
[2026-05-26T12:07:23.292] [INFO] app - start main process: linux /nix/store/s8kk4glbxqb6ixgxlkxlsv81hrqd3yxy-electron-unwrapped-40.10.0/libexec/electron/electron 167179
[2026-05-26T12:07:23.294] [INFO] app - app: electron-shogi 1.27.3
[2026-05-26T12:07:23.294] [INFO] app - process argv: /nix/store/s8kk4glbxqb6ixgxlkxlsv81hrqd3yxy-electron-unwrapped-40.10.0/libexec/electron/electron /nix/store/bf1akjh8fhmsvbb5g12116apx4677v9b-shogihome-1.27.3/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-05-26T12:07:23.586] [INFO] app - on will-finish-launching
[2026-05-26T12:07:23.623] [INFO] app - create BrowserWindow
[2026-05-26T12:07:23.721] [INFO] app - load app URL
```
https://github.com/user-attachments/assets/2397fb49-b6da-449d-b918-4de60fc452e3

Reviewed-by: kachick <kachick@users.noreply.github.com>
