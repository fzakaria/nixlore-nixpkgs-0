From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whisperx: crashes - missing omegaconf module
Date: Thu, 15 Jan 2026 13:25:46 +0000
Message-ID: <460172.c3754807661@nixpkgs.nixlore.dev>
In-Reply-To: <460172@nixpkgs.nixlore.dev>
References: <460172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460172#issuecomment-3754807661
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the issue. At a brief glance I assume the pyannote-audio package is too new (we have 4.0, upstream uses 3.x), but when I get a chance, I shall take a closer look :)
