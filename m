From: "AiroPi" <AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Wed, 04 Feb 2026 20:43:53 +0000
Message-ID: <485123.c3849654508@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3849654508
X-GitHub-Login: AiroPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was defined to true before this commit by uwsm : https://github.com/NixOS/nixpkgs/commit/65a8d3d7b679ab1a091146c3dff072f2e92b678c

Have you tried to set this to true explicitly ? Does it fix the issue ?
