From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flightgear: 2024.1.1 -> 2024.1.3 ; simgear: 2024.1.1 -> 2024.1.3
Date: Tue, 23 Dec 2025 22:54:23 +0000
Message-ID: <473497.c3688162638@nixpkgs.nixlore.dev>
In-Reply-To: <473497@nixpkgs.nixlore.dev>
References: <473497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473497#issuecomment-3688162638
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a pop-up saying

```
Missing shared models

The shared scenery models are not installed correctly. This
will cause missing elements in all scenery. Enable
automatic scenery downloading, or download the shared
models from https://www.flightgear.org/scenery/shared-models
and add them to your scenery list.
```

when running `fgfs`. I'm not sure if the problem is new, or only the pop-up? (The pop-up doesn't show on nixpkgs master branch.)
