From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: fix big-endian upb decoding issues
Date: Tue, 17 Mar 2026 08:18:40 +0000
Message-ID: <499461.c4073147923@nixpkgs.nixlore.dev>
In-Reply-To: <499461@nixpkgs.nixlore.dev>
References: <499461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499461#issuecomment-4073147923
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving this some time in case the maintainer wants to chime in with a review, otherwise LGTM. Confirmed that this fixes building `protobuf_33` on powerpc64-linux.
