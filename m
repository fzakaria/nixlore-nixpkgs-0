From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 34.0 -> 34.1
Date: Fri, 20 Mar 2026 21:17:40 +0000
Message-ID: <501718.c4101006864@nixpkgs.nixlore.dev>
In-Reply-To: <501718@nixpkgs.nixlore.dev>
References: <501718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501718#issuecomment-4101006864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501718 --package protobuf.tests --package protobuf`
Commit: `fb2d510acd69126c3b06c7df309a7dea6755039a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- protobuf.tests.celery
- protobuf.tests.celery.dist (protobuf.tests.celery.dist.dist)

  :white_check_mark: 6 packages built:

- protobuf
- protobuf.debug (protobuf.debug.debug)
- protobuf.tests.grpc
- protobuf.tests.pythonProtobuf
- protobuf.tests.pythonProtobuf.dist (protobuf.tests.pythonProtobuf.dist.dist)
- protobuf.tests.version
