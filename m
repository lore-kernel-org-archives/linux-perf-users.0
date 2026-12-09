Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843422;
	b=b4va/iQtX3AYgEexi22tVyE4B1DbG7+9yz/LuQXY7bGo2ks1vAvMAzEZBLh8JkXjxmj+
	 b0xQTG1vPf2B6/R3wv6Sr1Fw7RProeIdmpJqrcUhFhVH7rJ7yIWuqNnG+xixOwOgMKV9g
	 DKRiuDuYUFu3iscUZeyuMCkeQ85unN0kZfTM1TVah4N/GCOVPfJqsNPOVxNcmVvFbLbdP
	 tW4c8/IIT9ekuMZ6kzn6ldApHE1hA6VDqXspVa4DD5J8N5x8G2II+K89mSxm4lT83a9w1
	 lJmrqLtslJB1RcnbBJdUGThoI6ykbQMNGGwSB96lDoJDHoh2Wnzgt3oTMDylZVxG7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	b=Fod++NTVdITJw6rUERWzcyPkeCPjd+OQZdOar22t8D8kBO8Vc0+x8JzGe3KnBSWOCUbc
	 /F9735eqZJhxxASJ28vWkH6Girh7pdZ0air4qLzTItYcbwYa4W0j8MtWg4g5kTFc09JMj
	 ebJ9CFC1+4am4d3tRt1vpKCfEy+G7U69ZJje7AaEDSNzmQP1ksFeMmUHw7N3LQBP36NXZ
	 /7yI+HgQKQ0NjNovmnooPWipQxn4xs8N7POPt7LlxvkMoqTkga3Gf6CwqREnJws6YiWb8
	 BbB0oYc4MAd6hSmcPN1otn4hR2z4k6yxO6zQhbVMF7Rc0ZWmG2HREvBHCFhbZkoODiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H53vGShv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE33C606A32D;
	Wed,  9 Dec 2026 19:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H53vGShv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C7B1F00936;
	Wed,  9 Dec 2026 19:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843422;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H53vGShvr4qr6zfJbrggcIEZVJ36O1Om57n8bJMStrXvE/gN6WhdxoDDPWmp3Y9uy
	 8h0GKPUQ9Up/jB08cNvUKVPb6TCybb0oXdYP1UycJbfGEQblnGxy65dfCVIil+MpDv
	 6MaOU58MW1tqQWrF6RR1XhW693YjW3/2QRtESnTFveJvGAA009n/586moTA9jsknth
	 j+jAZGVi0wy2nRr2h5F7Mq4OY0Iyl2wWgsddkmOSuBTHcPZWpL2WZxDJXNF4qCmTGo
	 cc31Q7+AugoCivSRoqoye4oOCBQHk/u5V28XXlCgeJii9NLanIk8VMfbAfBdd4Ay+u
	 vGCrwW8pUyzcw==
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
Subject: [PATCH v7 1/5] perf annotate-data: Skip the standalone lock prefix line
Date: Wed,  9 Dec 2026 16:10:08 -0300
Message-ID: <20261209191012.27403-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209191012.27403-1-acme@kernel.org>
References: <20261209191012.27403-1-acme@kernel.org>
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

