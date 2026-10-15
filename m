From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Thu, 15 Oct 2026 13:38:28 +0000
Message-ID: <573890.r5534011157@nixpkgs.nixlore.dev>
In-Reply-To: <573890@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#pullrequestreview-5534011157
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, think this needs more. I do like the idea of renaming it to "accelerator" since that can apply to things like Tenstorrent's or Ainekk0's hardware. I'm also working on my own GPU so would be interesting to see if this could fit in. Like Connor mentioned, I am doing a lot with FPGA's but I am not completely sure how to make the FPGA shape fit as I think toolchains are good to package but FPGA flows themselves shouldn't be in Nixpkgs.
