From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nanovna-saver: doesn't install .desktop file
Date: Tue, 28 Oct 2025 07:54:35 +0000
Message-ID: <456245.c3455051668@nixpkgs.nixlore.dev>
In-Reply-To: <456245@nixpkgs.nixlore.dev>
References: <456245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456245#issuecomment-3455051668
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
install -Dm444 NanoVNASaver_48x48.png $out/share/icons/hicolor/48x48/apps/NanoVNASaver_48x48.png
```

try using this instead
