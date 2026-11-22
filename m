From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: talk to the backdoor over a virtio serial port
Date: Sun, 22 Nov 2026 15:29:52 +0000
Message-ID: <591743.c7081348087@nixpkgs.nixlore.dev>
In-Reply-To: <591743@nixpkgs.nixlore.dev>
References: <591743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591743#issuecomment-7081348087
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't taken a deep look yet. Fine for me to move down this route if we're fixing immediate issues. I want to be open however that the path I'd like to explore in the future is going via vsock on the guest side and having a proper protocol.
