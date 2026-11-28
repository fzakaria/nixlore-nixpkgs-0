From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-artwork.wallpapers: render simple-blue and simple-dark-gray at 5120x2880
Date: Sat, 28 Nov 2026 20:50:12 +0000
Message-ID: <573404.c7245576411@nixpkgs.nixlore.dev>
In-Reply-To: <573404@nixpkgs.nixlore.dev>
References: <573404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573404#issuecomment-7245576411
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Can we fetch the SVG wallpapers from the branding repo then?

> Edit: when I add `width="5120" height="2880"` to the SVG, I can add it as a wallpaper without bluriness. So that's an option as well. Although ideally GNOME would render SVG screenshots at the resolution of the screen, not at some resolution embedded in the SVG.

Has anyone looked into why this happens? This might be something worth reporting upstream if it's not already known.
