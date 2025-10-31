From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 141.0.3537.99 -> 142.0.3595.53
Date: Fri, 31 Oct 2025 18:27:20 +0000
Message-ID: <457310.c3474344031@nixpkgs.nixlore.dev>
In-Reply-To: <457310@nixpkgs.nixlore.dev>
References: <457310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457310#issuecomment-3474344031
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone encounter this issue, or is it just me ?
> 
> ```sh
> 
> /nix/store/j4gqk1bm7qzw7m12wa1pj24wq92r5dza-microsoft-edge-142.0.3595.53/bin/microsoft-edge
> 
> [1031/185528.833775:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
> 
> fish: Job 1, '/nix/store/j4gqk1bm7qzw7m12wa1p…' terminated by signal SIGTRAP (Déroutement de suivi/point d'arrêt)
> 
> ```

I am unable to reproduce, can you give more details? Do you use work account sync?
