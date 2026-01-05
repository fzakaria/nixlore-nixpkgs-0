From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm: fix build
Date: Mon, 05 Jan 2026 19:06:42 +0000
Message-ID: <477234.c3711732421@nixpkgs.nixlore.dev>
In-Reply-To: <477234@nixpkgs.nixlore.dev>
References: <477234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477234#issuecomment-3711732421
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477234`
Commit: `35606c0780c572993233dcb152613c2d835d58f6`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.llm-fragments-symbex
- python314Packages.llm-fragments-symbex.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist

  :white_check_mark: 141 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- llm
- mycli
- mycli.dist
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-cmd
- python313Packages.llm-cmd.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-deepseek
- python313Packages.llm-deepseek.dist
- python313Packages.llm-docs
- python313Packages.llm-docs.dist
- python313Packages.llm-echo
- python313Packages.llm-echo.dist
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-github.dist
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-pypi.dist
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-reader.dist
- python313Packages.llm-fragments-symbex
- python313Packages.llm-fragments-symbex.dist
- python313Packages.llm-gemini
- python313Packages.llm-gemini.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llm-git
- python313Packages.llm-git.dist
- python313Packages.llm-github-copilot
- python313Packages.llm-github-copilot.dist
- python313Packages.llm-grok
- python313Packages.llm-grok.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.llm-hacker-news
- python313Packages.llm-hacker-news.dist
- python313Packages.llm-jq
- python313Packages.llm-jq.dist
- python313Packages.llm-llama-server
- python313Packages.llm-llama-server.dist
- python313Packages.llm-mistral
- python313Packages.llm-mistral.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.llm-openai-plugin
- python313Packages.llm-openai-plugin.dist
- python313Packages.llm-openrouter
- python313Packages.llm-openrouter.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.llm-perplexity
- python313Packages.llm-perplexity.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-fabric.dist
- python313Packages.llm-templates-github
- python313Packages.llm-templates-github.dist
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-datasette.dist
- python313Packages.llm-tools-quickjs
- python313Packages.llm-tools-quickjs.dist
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-simpleeval.dist
- python313Packages.llm-tools-sqlite
- python313Packages.llm-tools-sqlite.dist
- python313Packages.llm-venice
- python313Packages.llm-venice.dist
- python313Packages.llm-video-frames
- python313Packages.llm-video-frames.dist
- python313Packages.llm.dist
- python314Packages.llm
- python314Packages.llm-anthropic
- python314Packages.llm-anthropic.dist
- python314Packages.llm-cmd
- python314Packages.llm-cmd.dist
- python314Packages.llm-command-r
- python314Packages.llm-command-r.dist
- python314Packages.llm-deepseek
- python314Packages.llm-deepseek.dist
- python314Packages.llm-docs
- python314Packages.llm-docs.dist
- python314Packages.llm-echo
- python314Packages.llm-echo.dist
- python314Packages.llm-fragments-github
- python314Packages.llm-fragments-github.dist
- python314Packages.llm-fragments-pypi
- python314Packages.llm-fragments-pypi.dist
- python314Packages.llm-fragments-reader
- python314Packages.llm-fragments-reader.dist
- python314Packages.llm-gemini
- python314Packages.llm-gemini.dist
- python314Packages.llm-gguf
- python314Packages.llm-gguf.dist
- python314Packages.llm-git
- python314Packages.llm-git.dist
- python314Packages.llm-github-copilot
- python314Packages.llm-github-copilot.dist
- python314Packages.llm-grok
- python314Packages.llm-grok.dist
- python314Packages.llm-groq
- python314Packages.llm-groq.dist
- python314Packages.llm-hacker-news
- python314Packages.llm-hacker-news.dist
- python314Packages.llm-jq
- python314Packages.llm-jq.dist
- python314Packages.llm-llama-server
- python314Packages.llm-llama-server.dist
- python314Packages.llm-mistral
- python314Packages.llm-mistral.dist
- python314Packages.llm-ollama
- python314Packages.llm-ollama.dist
- python314Packages.llm-openai-plugin
- python314Packages.llm-openai-plugin.dist
- python314Packages.llm-openrouter
- python314Packages.llm-openrouter.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.llm-perplexity
- python314Packages.llm-perplexity.dist
- python314Packages.llm-templates-fabric
- python314Packages.llm-templates-fabric.dist
- python314Packages.llm-templates-github
- python314Packages.llm-templates-github.dist
- python314Packages.llm-tools-datasette
- python314Packages.llm-tools-datasette.dist
- python314Packages.llm-tools-quickjs
- python314Packages.llm-tools-quickjs.dist
- python314Packages.llm-tools-simpleeval
- python314Packages.llm-tools-simpleeval.dist
- python314Packages.llm-tools-sqlite
- python314Packages.llm-tools-sqlite.dist
- python314Packages.llm-venice
- python314Packages.llm-venice.dist
- python314Packages.llm-video-frames
- python314Packages.llm-video-frames.dist
- python314Packages.llm.dist
