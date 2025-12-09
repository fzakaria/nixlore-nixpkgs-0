From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.43.0 -> 2.44.0
Date: Tue, 09 Dec 2025 00:04:58 +0000
Message-ID: <467916.c3629573410@nixpkgs.nixlore.dev>
In-Reply-To: <467916@nixpkgs.nixlore.dev>
References: <467916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467916#issuecomment-3629573410
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems upstream sets another option: https://github.com/googleapis/google-cloud-cpp/blob/826dd38828baf678be4e83e2909f595b933ee25f/ci/cloudbuild/builds/check-api.sh#L51, GOOGLE_CLOUD_CPP_ENABLE for this.
