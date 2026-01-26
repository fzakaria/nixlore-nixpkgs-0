From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 13:30:28 +0000
Message-ID: <482332.c3799618412@nixpkgs.nixlore.dev>
In-Reply-To: <482332@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#issuecomment-3799618412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mudlet` fails similarly on Hydra too:

https://cache.nixos.org/log/0437brxizxk3f7n8s3lvi4gyymhahv4v-mudlet-4.19.1.drv

Seems like a classic GCC 15 error. cc @alicerum @pstn @cpu @felixalbrigtsen .
