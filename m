From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre has a Path Traversal Leading to Arbitrary File Corruption and Code Execution
Date: Fri, 13 Feb 2026 10:35:10 +0000
Message-ID: <488052.c3896433524@nixpkgs.nixlore.dev>
In-Reply-To: <488052@nixpkgs.nixlore.dev>
References: <488052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488052#issuecomment-3896433524
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I hadn't considered the backport requirements. Just opened a pr for the other two CVEs for calibre, I can keep my fixes around for a general calibre version bump soon after they merge.
