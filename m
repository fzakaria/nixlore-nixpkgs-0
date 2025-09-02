From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: fails to launch
Date: Tue, 02 Sep 2025 00:19:01 +0000
Message-ID: <439333.c3243442456@nixpkgs.nixlore.dev>
In-Reply-To: <439333@nixpkgs.nixlore.dev>
References: <439333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439333#issuecomment-3243442456
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be a Spotify bug. Removing Spotify from .cache and .config fixes it.
