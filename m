From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogitproxy: init at 0-unstable-2026-11-21
Date: Thu, 19 Nov 2026 19:14:19 +0000
Message-ID: <563144.c7019496202@nixpkgs.nixlore.dev>
In-Reply-To: <563144@nixpkgs.nixlore.dev>
References: <563144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563144#issuecomment-7019496202
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like from the go 1.27 update

Ack, seems like it; updated to use `buildGo126Module` and things pass now
