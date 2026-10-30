From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: aws-lc-sys: link aws-lc via pkg-config
Date: Fri, 30 Oct 2026 02:32:08 +0000
Message-ID: <577681.r5707428827@nixpkgs.nixlore.dev>
In-Reply-To: <577681@nixpkgs.nixlore.dev>
References: <577681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577681#pullrequestreview-5707428827
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Ran the tests to make sure it didn't obviously break anything, but I don't think they exercised this specific library,

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
