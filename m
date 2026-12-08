Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703665;
	b=jimtnGNM3MRSHgSeWfZz9CcT61H9VipN8E2BGeYjdXcjeH0IbdU0WmmcSP4mXqf4nTxT
	 LL73zzaNCmT5Rl4yA288YoekIZS0eNBbIgJxVAi1Tav6l8qpR/YwB/x3PGfHz14hnu9m7
	 0wLx8Y8hLjwJGkyaWhbpmOV79VtOqsfHmLUOyWy/l5HMZXXk6lTXqc6O/0eM0FB0JAgVU
	 OJjrQtDugDQZs9g/W3QlIRV1vngUvjg91n3Ab32hoIfW6z8BLJKNsr3ZhbCca+g0pDn4F
	 ahcyREBBHxdczLgFhXhp/dfvZpqtxHJ0GnYGXclGO7wb2KjMwgcZbiljDy+X8YcodUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0uTIbP2V8SVkZt61iDaORiXuDqa5FV95zfnnbN/p4qc=;
	b=fuD8IYdlVl91/RedASeNqU/2MsTi75D2JZWiP2EN++5449/Sz0KeuJBiH3xXCjA/SFYz
	 P94aiZH+SP46wqFHsQ/2gG0b7kqqqQXzMp0paSKSPkU1M8J5CpmQSNMtOgZwnaBFb01o9
	 YTZj8GwqFuV/8uq513/U7NviEpUx7tzn9u0kOSjnt7QH6DIC9YRNftNWZ1DRdzhU45sOr
	 AobvVf1HzWRmXObMD9NslcCnzHqVwqSI611HEzYgZ2VU5YslFkee1N7KLF7IQuIFRkMzg
	 wn2+b6W/neOLRh0QrlHS26T4gO7FkL690auzadrEW54Tfr7Y+naBRh4+PP01bdwYzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqP0QtR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F46606A339;
	Tue,  8 Dec 2026 04:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqP0QtR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8D61F0092B;
	Tue,  8 Dec 2026 04:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703665;
	bh=0uTIbP2V8SVkZt61iDaORiXuDqa5FV95zfnnbN/p4qc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eqP0QtR2QhaXuKW5CH1xMR6iUA1URMVvJjytE9zZjKVctMvxqJDMtKKWZX4rZ4pBt
	 A2udO1ohE9woGW8G6FZECBkiLAztTRew5V0MhpHXCs6warUoiESpO6LEWMTOaOSnTE
	 y46qWyvGUo787rXVU7RW1ArD6nf2pPGuWRLB2jUwBSVFcpWgcBEzxzYD4GxPEnUoCe
	 PLB1IG6KdW13QxGrKKyUW8rvl6S/JSnqvxESURp3Ye3hDiwjquWQFc59pHY//T94uR
	 7js5VhmonXa3NVbbNnznVPA9iZq28ZGKpZiWOEzWAs4yVH9VfP2Y4lJlL2IsglHcXB
	 bKxMY8NaON5+w==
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
Subject: [PATCH v5 1/4] perf annotate-data: Skip the standalone lock prefix line
Date: Tue,  8 Dec 2026 01:20:51 -0300
Message-ID: <20261208042054.31225-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208042054.31225-1-acme@kernel.org>
References: <20261208042054.31225-1-acme@kernel.org>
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

