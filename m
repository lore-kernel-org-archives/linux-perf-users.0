Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194050;
	b=4EpadcPjwf3Pip9XNyhzuXaKohcHqFQUf1nP2N6I5GVI/Zq4doOAVbPEg1kNV+qf2Wk4
	 jaZWJlvaKxk3Dv+pmfbmB/LPBR2CngB3yn8rbVTogypXU6YL1mywLYMRVSw5feYyXsk/2
	 HLmWfqCI8ACNUuinXdeJbaeoDwVl0C1yt2pXepFDQgyaStR9IpQTrXTcPkaDAwHAqdV1d
	 LPSu2123oAw/jiAUwzNyJNBZmlv5wE3DO5ApzdzZfQ3Z4Ma+SVsOpZa7UppFeEjDF5Lsk
	 HEjkpTaKGyS/73lOLXZcNH3p66W/kGuUP7euks5GW1V6/+zOjtHbKmy7qP9AE5pP/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SsqR8d7ktz68IY4ruCnEKMGDJYAE6kXxwtlr4pbtdTI=;
	b=sbjGpAU06RyP6NLMBgKk4cnP2rl3xVc054TynL4gCEYQiYAt6VQ6dtdcX89P4oWm0fjQ
	 Ia4RIK165qjfgeWOfOTVRKG4ZdMDek4CEvIhXot6ShB4nwAmJsIFsNAFzlbeo8hk0o118
	 f3uLb/2Gw0gc85xo/TSbObhSCuGiKeCsjXJg49UbTEUoSQ3aSuiDbdbKxwbbvvX0pktUY
	 WLuZBEoIknZysb2nkeBqVQmhqjUCae9WCk/T5Vybtofoo1ESa1lqtxSO9Pil+C+aj3DHw
	 0j0u6PbpjhXZDdZndSz7GJ+zwugjFCNAIenU0cjzh+DqXMG59AV8+4Hhg6iIr6Uutgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ODO/4TjV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B8606A338;
	Sun, 13 Dec 2026 20:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODO/4TjV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A02D1F01565;
	Sun, 13 Dec 2026 20:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194050;
	bh=SsqR8d7ktz68IY4ruCnEKMGDJYAE6kXxwtlr4pbtdTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ODO/4TjVqGhMMA5ojTgkjahMrmypROXOjRFYjkUZrnEQ2CnlE+UL0VIIW5KFGKaLT
	 iAWQeF5el88Hy+VQMJK4oMLf+1fJXh7br394wZ8KBP4SGKnaaHgCOtCGafpGtxAO5M
	 5k5IUd0kfiNRxDffpdKtjNH1fCXW5nTKlpUyMzURI+z+le4a925q8QVeZJaGjjlri0
	 gZaVQAe5wjI3Y1rkFZ695WdGR38y5+a7PtlZFOsNsG64zlaaEHLlejl4HDPtHCCjVr
	 b/CsmlwiYRYfUjXpPlDOtydwseFp8elYFSGOuAIq/wbxSnz4GsuxByIzQDZgZNtDi3
	 PeT4CJNlIys9w==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 1/8] perf annotate-data: Skip the standalone lock prefix line
Date: Sun, 13 Dec 2026 17:33:47 -0300
Message-ID: <20261213203354.18620-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213203354.18620-1-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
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


