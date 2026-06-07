From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eval-type-backport: 0.3.1 -> 0.4.0
Date: Sun, 07 Jun 2026 20:55:08 +0000
Message-ID: <529243.c4644073311@nixpkgs.nixlore.dev>
In-Reply-To: <529243@nixpkgs.nixlore.dev>
References: <529243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529243#issuecomment-4644073311
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529243`
Commit: `516df5b1335029b47a082e04d81430f27b449aac`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 50 packages built:

- aider-chat-full
- aider-chat-with-help
- esphome
- lasuite-docs
- mistral-vibe
- newelle
- python313Packages.banks
- python313Packages.eval-type-backport
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-workflows
- python313Packages.mistralai
- python313Packages.outlines
- python313Packages.smp
- python313Packages.smpclient
- python314Packages.banks
- python314Packages.eval-type-backport
- python314Packages.llama-index-workflows
- python314Packages.mistralai
- python314Packages.smp
- python314Packages.smpclient
- smpmgr
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 49 packages built:

- aider-chat-full
- aider-chat-with-help
- esphome
- lasuite-docs
- mistral-vibe
- newelle
- python313Packages.banks
- python313Packages.eval-type-backport
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-workflows
- python313Packages.mistralai
- python313Packages.outlines
- python313Packages.smp
- python313Packages.smpclient
- python314Packages.banks
- python314Packages.eval-type-backport
- python314Packages.llama-index-workflows
- python314Packages.mistralai
- python314Packages.smp
- python314Packages.smpclient
- smpmgr

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- esphome
- python313Packages.smpclient
- python314Packages.smpclient
- smpmgr

  :white_check_mark: 9 packages built:

- mistral-vibe
- python313Packages.eval-type-backport
- python313Packages.llama-index-workflows
- python313Packages.mistralai
- python313Packages.smp
- python314Packages.eval-type-backport
- python314Packages.llama-index-workflows
- python314Packages.mistralai
- python314Packages.smp

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- esphome
- python313Packages.smpclient
- python314Packages.smpclient
- smpmgr

  :white_check_mark: 40 packages built:

- mistral-vibe
- python313Packages.banks
- python313Packages.eval-type-backport
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-workflows
- python313Packages.mistralai
- python313Packages.outlines
- python313Packages.smp
- python314Packages.banks
- python314Packages.eval-type-backport
- python314Packages.llama-index-workflows
- python314Packages.mistralai
- python314Packages.smp
- unstructured-api

---

python313Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 9.92s ==============</pre>

python314Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 8.21s ==============</pre>

---

python313Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 6.89s ==============</pre>

python314Packages.smpclient
<pre>address = (&#x27;127.0.0.1&#x27;, 1337)

    def _sock_connect(self, fut, sock, address):
        fd = sock.fileno()
        try:
&gt;           sock.connect(address)
E           PermissionError: [Errno 1] Operation not permitted

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/asyncio/selector_events.py:653: PermissionError
=========================== short test summary info ============================
FAILED tests/test_smp_udp_transport.py::test_ipv4_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_smp_udp_transport.py::test_ipv6_detection_real_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_connect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_UDPClient_disconnect - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_error_received - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost_no_exception - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_udp_client.py::test_connection_lost - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_send - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_udp_client.py::test_receive - PermissionError: [Errno 1] Operation not permitted
============= 7 failed, 176 passed, 14 skipped, 2 errors in 6.09s ==============</pre>
