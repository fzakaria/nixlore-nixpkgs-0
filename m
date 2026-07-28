From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Tue, 28 Jul 2026 11:26:35 +0000
Message-ID: <544859.c5103527224@nixpkgs.nixlore.dev>
In-Reply-To: <544859@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#issuecomment-5103527224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to merge this, but we hit some new todos:
- [x] 3.0.4 update
- [x] the ai part is not working, yet.
  ```
  [Errno 30] Read-only file system: '/nix/store/5vgzx5qv0fmabkrvxb8hixpjgnr2zhg8-python3.14-llama-index-core-0.14.23/lib/python3.14/site-packages/llama_index/core/_static/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4.9fcdf14a-a2ac-4450-ab9e-bde271f9becf.tmp'
  ```
  
I am going to take care of them over the day and want to merge this than later, hopefully.
