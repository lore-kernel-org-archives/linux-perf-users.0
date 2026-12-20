Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738044;
	b=LgUs3AQvIVosc3KDuy9d6IRP0FNnXbIOibgRRoHnf4QLULBbqFRUf9Io08FsKIXI91Bx
	 Cq2hFuDIjBnSlo+7I461lp/ji+AFSz2GfliBsDywkH3f1Ul1byMCKPV5U8DqygvZYdKnk
	 ce7g6DLm+QuJH+Nkoa9v7SYpXyjgNTufTl2dnmz4kfdOpggUVAf35YAJze/DrFmYgzSp2
	 OqHVWFYtZgDfmhON/CkVfMw+NVM6NCqEAMw64LjC4BADxomu+XEHNFXGw+JuWAcNg/4/q
	 z9rcxozD7e8iFuqfQLnkNIN5vdeaJuM4Cdr+VL7wVkjZbE6CHIkmjmTq+SjobFg7xbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738044;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hDK8ld/adu4GKzYqEhiIi6oq2pEzCdxWfRP0yCi/hpc=;
	b=hJzDyElf/r7hZJxaivIA1sJK0+BHrU9FOBrxgarQsTTVqfhHlQQ21SpA0hne0CmTztIY
	 Fzm6l/aA0kcexEb76kdf69QH4MNmByVKSpt7MX6vWxF+Nc8m1MC6tFJpLuIFwYQo8Qab5
	 Nxx7oeGRrKhg5QBrx8pVPIwNuqWadMmuggJECSI5X1y55ASpGubbUN2vjdlqsN3nqnR7f
	 czV/JVFwT7g5lLse8ItGl2B73xJptSskf4AlRDqLsDGK7YcjRp8GDFZIxaXUU8f+8kHs1
	 dl4kxajvxq70cal8R1utFmgYIbGfCy7wyzBhjdDtEq0rtoyRa6pgwtX4PCwlYdX7N7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTi5f+9Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987B4606A33A;
	Sun, 20 Dec 2026 03:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTi5f+9Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738044;
	b=r4e/poppLT3TkH67w2UXA6+PtkHEdNlXO1V0t83UUmRzQ6M3U6mXcdkJoxOJSw5S3+kn
	 PqCZVgedblBhz6lkTz8NZFGIY8sVHqitv9CP7cFHrzC6mYt8tsOVuSchPNVwUKdd7flYf
	 g5UB5Wy72AN5m6qMtv5OF6HJRH9gtbkbYw098Nsa/RpKVUBOpikjoXzn/4XAEmXdBjd4Q
	 rcogN58CkMK3TlzDIiQlj4t4+/seRIJFyHWY7kg5/qxFTWs1/LPSQNRgW0QAbRWJcN7sz
	 KBpz7b9lMRt1doSk8iCtJcT+2G+V8kTPNvzX7ni5WMrlZ06WZbE9CN+BqGxE/4AVPTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738044;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hDK8ld/adu4GKzYqEhiIi6oq2pEzCdxWfRP0yCi/hpc=;
	b=ymDT+z/2WGExuHnsItLBMhjIdKvC4ppkXoRwQ12biDqanQfb3LdagrsgTlSnh7Hf5Uv2
	 obSTwf4Jb5CW2ny+gqbohZ5ijaTrEvApwcbxxwhHLn4qGI+y58Q6TVy3Zptm5HJCte5IC
	 vkVIQfntd91FX47/KaYMSb915JT5BSjyLDq+qnXNs5UEjVwuDoOuUcB0t0qHCImhKaeqf
	 02Chbnani5Ja/fIXn49bz4Er6AhoYvdLFNPWxvffSpuN0HpDJqqcrmpmlvrxuPRW9Qp9q
	 86xUQg12npsIEZhZwNCeNKEh1TSC0bFbU7Bcp+vQcrUUbGWX9tlDBWTyEMPg4D1mG1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C34F01F000DD;
	Sun, 20 Dec 2026 03:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738044;
	bh=hDK8ld/adu4GKzYqEhiIi6oq2pEzCdxWfRP0yCi/hpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WTi5f+9ZtZx/Z3A9byBcHhSYNATsio+e6nRM6qlTfrpyR5kJWfVm8tYtvzy2ZqFYW
	 jw8Khukej/vnQ7zeZPDm4vO4Ddu/L6HpSNcMQSK8rAAJgXmHLZDn5nJbe0cXtloPyz
	 r01xVQHpYZF+YhssNaqBT/jY1qWrbkx3CIM1G39Jjw5mwfg8LHpWWlWqUOekKoD//Q
	 prQl4gE3cZGFcwmlJhyx6CoRUbDwVs/CX67W3HXZJqkGHAz9U0LL13doxG2Bce1QM0
	 E+EEBQJKDUal+eLl3EeIdlTUtv4Hk4UKbe90hOF8k/kCgy3HJgnZhEjFCtvLdMWm08
	 BIHou9SUVRp8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4931355AE6;
	Sun, 20 Dec 2026 03:40:43 +0000 (UTC)
From: Alireza Haghdoost via B4 Relay <devnull+haghdoost.uber.com@kernel.org>
Date: Sat, 19 Dec 2026 19:36:13 -0800
Subject: [PATCH 4/5] perf data: Add --lazy-load-symbols option to perf data
 convert
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-perf-data-pprof-v1-4-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
In-Reply-To: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alireza Haghdoost <haghdoost@uber.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2154; i=haghdoost@uber.com;
 h=from:subject:message-id;
 bh=XB/k7mQl6AZ93TYkO6xLMWtnbOVd3F4WDV4LuWeGtTU=;
 b=owEBiQJ2/ZANAwAIAVNlBDxl2ALYAcsmYgBrJ043BiDvYh2WcgG/p6lluksWeBus1IOOp3b3P
 eGviEYHU12JAk8EAAEIADkWIQS5+sFL3gX/8PrA0S1TZQQ8ZdgC2AUCaydONxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQU2UEPGXYAths5g//YDzkoI7gwa3spCr5j56aSU/GobZEGzA
 xEZ3KmyzkCu7nnuA1ML7p2cERYfw2PhJ2BPsx15ZlEaTtMw+wRCKcIIqizZsZsyFxp5z+V9Us/7
 L9Wz9xDb3WfLiumiRZ+FrZ+EMtKgyV1xMRKFVEXLbKTgF3+xkFRBdxL/V/UbnKf94ljo2lp063j
 r0LDpoGd9Cg0I+A6FO5zhVyqmdjtDkmRmDupEVb5UnHPJFY6SuL7W18Y9+6p8ZXC2Yc/c+8fbi3
 ZE0wZaBnNoZ6VRkQd37Aw+gz6h30cufsfmxa6OgX0xIh88kDI9oeNjCT+wUn6bcPYUgZCxVnPaw
 xAXx/kYFje44JX4KorzB7e9BiUSS0/q3oCjXvU3dHR0adkLMOuIlPUDZqYSc4ifyP8RHC5Xov7b
 7/wBmRUnZEcCkAqw/wq/7gN4aNvBeI8MUUCPhXs61EU7sWnhYfPg1/mzaEYm26tCqjnoUG80svD
 vNxbKyVpNoVjb0m0+e8DPPngJ7P7Y0D67T54XobyabTXXuSk73hZFrBRrDZRW51n7dX23Tk1ALB
 AY8uENnss8scrxFEzhBIb/Bh6PAxi/fGjYd2Q/S81QILmIC5JXW+pMRi37fXQ9rNbVoVwB3TD1Q
 FVchpIL6k8AI7q8I7GMZovKmXuQYTbAHtMYcD6SPG6n7HqomJsYs=
X-Developer-Key: i=haghdoost@uber.com; a=openpgp;
 fpr=B9FAC14BDE05FFF0FAC0D12D5365043C65D802D8
X-Endpoint-Received: by B4 Relay for haghdoost@uber.com/default with
 auth_id=764
X-Original-From: Alireza Haghdoost <haghdoost@uber.com>
Reply-To: haghdoost@uber.com
Content-Transfer-Encoding: 7bit

From: Alireza Haghdoost <haghdoost@uber.com>

Expose `symbol_conf.lazy_load_symbols` as `--lazy-load-symbols` in
`perf data convert`, matching `perf report`, `perf script`, and
`perf annotate`.

When converting profiles from large C++ or Go binaries, eager symbol
loading materializes every symbol in every mapped DSO even if only a
small fraction of symbols appear in callchains. Enabling
`--lazy-load-symbols` loads symbol names on demand and substantially
reduces converter RSS while producing identical output (on a
45,073-sample multi-process profile including 525 MiB C++ and 338 MiB
Go binaries, peak RSS drops from 332.2 MiB to 182.0 MiB with
byte-for-byte identical pprof output).

Signed-off-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/Documentation/perf-data.txt | 4 ++++
 tools/perf/builtin-data.c              | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/tools/perf/Documentation/perf-data.txt b/tools/perf/Documentation/perf-data.txt
index d9cb496189fc..aef240ffb01e 100644
--- a/tools/perf/Documentation/perf-data.txt
+++ b/tools/perf/Documentation/perf-data.txt
@@ -39,6 +39,10 @@ OPTIONS for 'convert'
 --symfs=<directory>[,layout]::
 	Look for files with symbols relative to this directory.
 
+--lazy-load-symbols::
+	Read symbol names only when they are needed instead of eagerly
+	loading full symbol tables for every DSO.
+
 --tod::
 	Convert time to wall clock time.
 
diff --git a/tools/perf/builtin-data.c b/tools/perf/builtin-data.c
index 5ac83be59884..172e8c52a882 100644
--- a/tools/perf/builtin-data.c
+++ b/tools/perf/builtin-data.c
@@ -47,6 +47,8 @@ static const struct option data_options[] = {
 			   "Convert to gzipped pprof (profile.proto) format"),
 		OPT_CALLBACK(0, "symfs", NULL, "directory[,layout]", SYMFS_HELP,
 			     symbol__config_symfs),
+		OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+			    "Read symbol names only when they are needed"),
 		OPT_BOOLEAN(0, "tod", &opts.tod, "Convert time to wall clock time"),
 		OPT_BOOLEAN('f', "force", &opts.force, "don't complain, do it"),
 		OPT_BOOLEAN(0, "all", &opts.all, "Convert all events"),

-- 
Git-157)


