Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849401;
	b=FIoO12RBgBNyMmKKnCKzVTagFQ77tGiamSN/pT5XSKZFiJS6yTyysQiOukykdJS/yWn8
	 g0jStODYYNpl3EpCcKeDs4pKz15v3dgfrSKoLSWyGLLL6V2IRacd9ImtjO5s6P0ru4+C+
	 aRIFron1xrjwduB3HbbZzJ8W05xe0dKsuVrIs/AtxPRKNOWTtkwesgColRB+/W5tDNTpu
	 +DMDnq9Tq9noS7vjgU2t9qSD16VUW8FKy3EhSEfFdv+zcgGK6YCJfsvJBCIRcziy5WI3l
	 OXAR7MNYWQiFpT5ONt19ANpZHnVsgobpJ0QPlWsNmjTklG+ycGEo4V5Tok5LBW+x/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	b=PfIBNdFKiRSIMbKWDBd5E5KuhRAzSXflQ+RQF0iR9VtprVl9drwHXO7fkNxTIc3+CIYW
	 OYbm00MCzeN31mclE7wCw0cIf4JFo6uGluYiK1P6zxif0jkYHNAGcWc6U5tDuDgA/nGrw
	 +rnUV9prU/43LJ1jUsZZ4TRD9CurmrT+VffGxbjnPj577XwP7sDg894D1BCqId32xE5gV
	 iMoW/oWnkJ5YWj73m2LhEXT1SAcm3YXQFMDVCobfHi/o+3cq08oegpfzlgQPY1zQmEixW
	 CnGMa8xJgBad7QKrgyOELQZIEOj3OuCH/bdWjpKu6vW+MbWKK0YjxZi/hMiD8FnbU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWTyivLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D5D606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWTyivLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C98B1F0092B;
	Wed,  9 Dec 2026 20:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849401;
	bh=CGKP75uWk2ErZonUOX9UQh5eSoqxMhxUpCVa0qo7Ml4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FWTyivLIoEZKRbPS5e5+LufNbsniCLBA9S35yPNLO3xU1ttbPrrCoelnhoXdjGYPS
	 e2Wia6gI7HgKLVfZ6o97ajNdYn7WVQh97MEv45vk9FGLnAMdFHvXg8Adn1p1MhW6pK
	 AKaQB/wGJk5leXyn+Y6kTjCDoZnsTH8lc8Jc/GaUcAeFTJuLcZHsF5+6/ArpKrtMmO
	 BmNur9iFhdsB4/lfPC8H5f3i3IAVOipbA8utALOZcAn7qHVyY4WSLnixyKsYggg0ph
	 muOngJrBNuEHRsqZIE/JuuRgXPZM1aq9t2dp7WoM6D0YJcnt6TyvHVXFkts5kvWmLV
	 8zULznwQxb3LA==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v9 1/5] perf annotate-data: Skip the standalone lock prefix line
Date: Wed,  9 Dec 2026 17:49:44 -0300
Message-ID: <20261209204948.22110-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209204948.22110-1-acme@kernel.org>
References: <20261209204948.22110-1-acme@kernel.org>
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

