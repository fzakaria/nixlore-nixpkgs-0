From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Thu, 04 Jun 2026 09:40:51 +0000
Message-ID: <506184.c4620921470@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-4620921470
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I remember, quite a bit of effort was put into enabling `erlangDeterministicBuilds` in https://github.com/NixOS/nixpkgs/pull/271288. I don't understand the full impact of the proposed changes, but we should probably loop in @happysalada, @scvalex and @mattpolzin.

cc @NixOS/beam
