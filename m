From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.20.1 -> 1.21.0
Date: Sat, 11 Apr 2026 07:31:47 +0000
Message-ID: <504718.c4228588631@nixpkgs.nixlore.dev>
In-Reply-To: <504718@nixpkgs.nixlore.dev>
References: <504718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504718#issuecomment-4228588631
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump looks fine to me but I haven’t tried building it. Would mostly just be concerned about the constellation of stuff built on top of ONNX breaking. Not sure we have a great story for testing that, though.
