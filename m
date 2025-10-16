From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] jrl-cmakemodules: 0-unstable-2025-05-04 -> 1.1.0, coal: 3.0.1 -> 3.0.2, example-robot-data: 4.3.0 -> 4.4.0, pinocchio: 3.7.0 -> 3.8.0, ndcurves: 2.0.0 -> 2.1.0, tsid: 1.8.0 -> 1.9.0, crocoddyl: 3.0.1 -> 3.1.0, aligator: 0.15.0 -> 0.16.0
Date: Thu, 16 Oct 2025 15:53:16 +0000
Message-ID: <427827.r3345668100@nixpkgs.nixlore.dev>
In-Reply-To: <427827@nixpkgs.nixlore.dev>
References: <427827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427827#pullrequestreview-3345668100
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirm that crocoddyl builds on Darwin with a trivial assimp fix, thank you very much! In the future, we may separate the derivations with and without Python support if they differ too much.

Reviewed-by: wegank <wegank@users.noreply.github.com>
