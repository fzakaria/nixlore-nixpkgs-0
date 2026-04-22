From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.8.12 -> 0.9.1
Date: Wed, 22 Apr 2026 05:26:26 +0000
Message-ID: <512099.c4293743201@nixpkgs.nixlore.dev>
In-Reply-To: <512099@nixpkgs.nixlore.dev>
References: <512099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512099#issuecomment-4293743201
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on aarch64-linux is caused by torchaudio as seen in CI: https://github.com/codgician/nixpkgs-review-gha/actions/runs/24727744297/job/72333354379#step:6:7794

Which is out of the scope for this PR. Marking it as ready for review anyway.
