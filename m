From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 21:52:10 +0000
Message-ID: <452799.c3417361295@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3417361295
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, somehow I forgot in the middle of everything I was on stable on that system. I just needed the `mkForce` for that option, nothing more. I'll close as we only need to wait till the new release. Thanks for everything!
