From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Add environmentFiles option
Date: Wed, 18 Mar 2026 06:07:11 +0000
Message-ID: <500670.c4079997032@nixpkgs.nixlore.dev>
In-Reply-To: <500670@nixpkgs.nixlore.dev>
References: <500670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500670#issuecomment-4079997032
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> let's go implement that instead 

There's nothing to implement, just do what I did in your personal config. Using LoadCredential in one's config is already pretty common and established. I don't think there are NixOS specific docs about why LoadCredential is preferred, but there are on the systemd website.
