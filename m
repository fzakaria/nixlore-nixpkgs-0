From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frigate viewer can read logs exposing admin and camera credentials
Date: Thu, 09 Jul 2026 09:23:07 +0000
Message-ID: <539890.c4923565569@nixpkgs.nixlore.dev>
In-Reply-To: <539890@nixpkgs.nixlore.dev>
References: <539890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539890#issuecomment-4923565569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log access is not provided on NixOS, since it would imply handing out journal access.
