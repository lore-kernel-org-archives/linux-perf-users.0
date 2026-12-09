Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846294;
	b=nmNARDktvoMC92BRsPTx19YLyMWAlIbevEyyB8vL9edhDY3WnCrSCfqjZ54+23Eqgc4n
	 ObWpe3CAnddtb/gSSi7FaMcUMf9JX3NPb5ds0OIS785pN7PcxQEEocgAI18zV/OGl1ypJ
	 64OYCI8IiSrjFniV26Den9SSRzy/aF26kIpSL2D88LO7j7zNOZlF3mlBPbWHFdTQp59eV
	 ZaiFr/ZM8iOT1L9HT7RZOi2Ngd3/Ko5Ik9+KROYx6Wdjcp0lqkEuWnqk8n7L0rGgemcrt
	 ZTNNklQvUlSgpqLAaK1eVqhlT5RnnLY8OHbxW8VwtabcwKxhjmQPW6RHwvcV4kWuxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	b=WrmmlohExF1Wl9Km1pZaS+/itc3ZkWXV3App471L+uTUvbRaiM84gZvLYnIsutDOGR/W
	 6PS9bFTpDTnkS2yl1iw+VT53UPAWNPpiCnFJSGcrgb32Pys32EZh337wRQtXGhGoD8TYe
	 jCGCpkH62huoDnhs7UHQO3mUS0TyPTdOkxWiZX+2NgoXcqclIlxikmn3kx03SmOqsNRIJ
	 7Nzz6+KAC+z33IkJVIwOcIF/bRELDLjvMnJJegi3+KKuALV9CK5T0fZOQbuL+DlXwsh8U
	 qLgm5ycX0Vp+LIiM98KNonpmXqGfgDwYVTHwpkvgfLacHd0gtfzJkN07MXLxCPjnqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbwM4riU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BB5606A331;
	Wed,  9 Dec 2026 19:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbwM4riU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0D51F00936;
	Wed,  9 Dec 2026 19:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846294;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZbwM4riUBmHM6myZs7xnAzifb69Tvq2FdgpCcT2djDYkSDxBX+09xbfv0b+DjT5uJ
	 qWP6cY2N+9dlZloGQ6eLK5mxzaJHhAu6dGKC0Y4AtBXGxQ0HygzZ/m7B/CKMCi6YcV
	 flKxT1UmS3hUtNZ6rrEEa4IkzFo8rgBhvZ5kZD31BriSYRkYsEuDSCHCBbrXPG09OY
	 +4RsIh1ZNqW96hTcapPRWsrTuK8bpJ2W9dHk24hf1E5YAIL0ByfJJ8WXq8SqU8GId3
	 LYOM80rLrz+3rgcKEswNX4iPAUk93VvJIf7r89f4QM5LX7aF3pptfy/C6eDfF/cjoa
	 sqLK3qOQct2gA==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v8 1/5] perf annotate-data: Skip the standalone lock prefix line
Date: Wed,  9 Dec 2026 16:58:01 -0300
Message-ID: <20261209195805.31443-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209195805.31443-1-acme@kernel.org>
References: <20261209195805.31443-1-acme@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Arnaldo Carvalho de Melo <acme@redhat.com>

llvm-objdump prints a lock prefix on its own line with the operands on
the next.  find_disasm_line() already skips it when resolving a sample,
but __hist_entry__get_data_type() walks it directly for --code-with-type
and counts it as an instruction with unparsable operands.  A prefix
carries no operands, so return early instead, matching the sample path.

Fixes: 30c5a3941d0f1633 ("perf annotate: Implement code + data type annotation")
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/util/annotate.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index e270d16ce1778487..8683c3fde4e70e45 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -3003,6 +3003,14 @@ __hist_entry__get_data_type(struct hist_entry *he, const struct arch *arch,
 	struct annotated_item_stat *istat;
 	int i;
 
+	/*
+	 * llvm-objdump puts a lock prefix on its own line, operands on the
+	 * next.  find_disasm_line() skips it for samples; do the same here so
+	 * --code-with-type does not count a prefix as a bad instruction.
+	 */
+	if (ins__is_lock(&dl->ins) && *dl->ops.raw == '\0')
+		return NULL;
+
 	istat = annotate_data_stat(&ann_insn_stat, dl->ins.name);
 	if (istat == NULL) {
 		ann_data_stat.no_insn++;
-- 
2.56.0

