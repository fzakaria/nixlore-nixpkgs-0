From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Thu, 11 Jun 2026 19:46:12 +0000
Message-ID: <525155.c4684340971@nixpkgs.nixlore.dev>
In-Reply-To: <525155@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#issuecomment-4684340971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is evil (injects hf-client into gradio/routes.py, breaking `configtest.py`): https://github.com/gradio-app/gradio/blame/af4945f63819d880546e970747c882d4e52162fa/gradio/routes.py#L57

Oh dear...
