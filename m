From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 8.5.0 -> 8.5.1
Date: Fri, 12 Dec 2025 05:07:48 +0000
Message-ID: <470039.c3644933887@nixpkgs.nixlore.dev>
In-Reply-To: <470039@nixpkgs.nixlore.dev>
References: <470039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470039#issuecomment-3644933887
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variable is not necessary if using `ollama-vulkan` (tested), but again, it should be set if using an added instance (not tested, but I assume so).

I will update the `longDescription`.
