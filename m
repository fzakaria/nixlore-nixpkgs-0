From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flightgear: 2024.1.1 -> 2024.1.3 ; simgear: 2024.1.1 -> 2024.1.3
Date: Tue, 23 Dec 2025 23:05:23 +0000
Message-ID: <473497.c3688177387@nixpkgs.nixlore.dev>
In-Reply-To: <473497@nixpkgs.nixlore.dev>
References: <473497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473497#issuecomment-3688177387
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor it's probably related to enabled by default scenery downloader https://www.flightgear.org/download/releases/2024-1-2/

can you check if you setting have it enabled ? otherwise try nuking ~/.fgfs ?

https://github.com/user-attachments/assets/a6ae22af-f1cc-4c0b-aec3-1054402be63a
