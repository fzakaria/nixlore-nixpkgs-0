From: "lordkekz" <lordkekz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncthing: add api key option and fix `override{Folder,Device}s` handling
Date: Mon, 10 Nov 2025 11:43:39 +0000
Message-ID: <441818.c3511103871@nixpkgs.nixlore.dev>
In-Reply-To: <441818@nixpkgs.nixlore.dev>
References: <441818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441818#issuecomment-3511103871
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`apiKeyFile` is also added in https://github.com/NixOS/nixpkgs/pull/401900 but with a different implementation (using REST API instead of CLI option of syncthing service).
