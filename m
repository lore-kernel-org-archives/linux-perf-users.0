Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836732;
	b=oP4vstF/xL+v9/xUP0Q+EwN9zulyiVrBu+ni+5zSFHUFXkwgnBZg2NiJ+11c1/ztfZLm
	 4YAQEpAQju7X6A8Qde9STsX40vG+kxf4FTq3rN4wG5b5sRxq9FWMa3oXP41+g08C0BZ3P
	 e263Gx38S17F4RYAEJlIDqI77d72fpOgmLGlMv4nV4sfXmUoQQOlLPqtXpEkZbzrHmIbQ
	 OUr+O9v6Sm+dsPuPGfpfwHHGaQh8nJuHF9XOmeFufApNJwPlDw3bz0qtlmHnzGFGjwrjD
	 0UKxrx8TwhDw/5xtJ7ziYgKSLSLrheVO9Gs/qHZuIUPJeM8iGru3n53Iwawz+WjTUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	b=Nm0Oq4W17CK7ycddQu5TcE50RpqjHURn7eIK8nekFVfjLMo7F2RUzB8AVUWDZxRIHCK3
	 8p5ijzKUp6vFsafA+0VsHjRAUtdd1FYxVZJKuU0JmFtOGTncbdiIM0Wlgsd0uT7UKMhX3
	 Sjp4XW2dy2OMJNHVwgBVaYoT1AJqPBl6CRxfN9gIPdf2a4+Pbba/BmcuFO8QbcxWQY6Zs
	 u295GOGBozwEavjKAFFwqhzqnIQkojnI5edkh72wIBRCOoaxwTEZkIyTEE4JfdDUEe6rv
	 SjxpIehExYKIhkn86Sva/QkVOA7UbT5/C0fZQr/WOCldlCLHw+RleWqRrVYXB+bp6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe4s5zML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EC2606A31D;
	Wed,  9 Dec 2026 17:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe4s5zML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46F71F0092B;
	Wed,  9 Dec 2026 17:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836732;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oe4s5zMLWJrI/57GjvFv46FR+5dbBeJgdeLLXvzvRP08WMuEj/S1VxxlNdQ4LnZbC
	 3JousOCx8RYU8mrTLpa2JrRvtYMZFsRmAF5B6X+Cryjlacwtc1tboN7Sib5FDs6owF
	 fE8TLnkrVfyUR8jjvbiF4/S59Xs6cmKyurmByOYctvxXzW4NZNeNcpuAmWG4pVQBAz
	 59Mip60nRLVU5+KgsQA3IAotvBdl+/BKHenpC1UzQBZJ937c5HD0o+s+E/ait54cZK
	 NwQ5Ifrqor0SIvvgThGRKnauem29+bIQh4NGZCKKcsdX0N0jtNbVbPlGQNWtpTxSjj
	 dJs1Vayvqfxiw==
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
Subject: [PATCH v6 1/5] perf annotate-data: Skip the standalone lock prefix line
Date: Wed,  9 Dec 2026 14:18:39 -0300
Message-ID: <20261209171843.19834-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209171843.19834-1-acme@kernel.org>
References: <20261209171843.19834-1-acme@kernel.org>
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

