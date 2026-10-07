From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.9.2 -> 1.9.5
Date: Wed, 07 Oct 2026 11:27:06 +0000
Message-ID: <571274.c6036937555@nixpkgs.nixlore.dev>
In-Reply-To: <571274@nixpkgs.nixlore.dev>
References: <571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274#issuecomment-6036937555
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran it by hand: `whisper-cli` from `whisper-cpp-vulkan` with the `large-v3-turbo` model on a 30 s Spanish recording of mine. It picked the Vulkan backend (Radeon RX 6800, RADV), finished in under a second and the transcript is what I said in the recording.

(English is not my first language; Claude helped me translate this.)
