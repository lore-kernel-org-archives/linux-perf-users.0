Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076284;
	b=xHNF4iMf+8r+BSlaxzk+TUOONU3e0og5xiTQb2bygfirmDVFw1ioR33c+KW+I4ySy2Q9
	 kCWMVXBst8vbT0ljJIIpBIV0kmy83RulWw9M5Sh960D0F0mRDuXpDt0t8WALcG0BILZ99
	 08bs4avkVG7S1/NRReRc7+lJKN9uyGjbYxJwR67cfT/ixheM0G9zb13/+2BKACb9ANyo4
	 zja25X9bI7+785wYQmwCuOVmuj8yIkkZVmwl1mlDqhfMO4LUBLCtGKJF36ZzEdx08DcND
	 zG4U5KvMDOIeb/UELUsmezhW11clBYh3x68YE29JxwG8NMbU+mYzwj79TsfjjqzJafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=apYIK0B9EIabk6/kmRcl4YncGA7evBYUmq8zxTfpx7w=;
	b=oRRdUQYyBjNrLUtZY9qyog6DCDlms12fW2c564j2/WJ9ojn7levJQV/YFiHO5kqeLGrQ
	 b5bYxyMTG0q3arxXDEnM9JgCio9EH62b4H9zL2w+/N0+ECX6muhyjKyZJoYhq8y3B0ASB
	 r2B+WUCc/ugF1/jtTFD4PtNB5bSCGJ0ISBgz0kUmXX9r67LBJVDJK8jX9b0hE8JC4CVfP
	 1vpyaDRU14sGWXD+EXbzJAXf0q1swzXk07cAE/ATtIDd1EeUAl54EJ7dThrFxaWZTBnQ1
	 9d099ZDNF2cS/kkJ1RZNkp4gCc26ILC/o9utVLJpTEY45YJ38DHoE7fu0CNYT7gHYTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iDqYQtaQ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE43606A332
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE43606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iDqYQtaQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12933779eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796076283; x=1796681083; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=apYIK0B9EIabk6/kmRcl4YncGA7evBYUmq8zxTfpx7w=;
        b=iDqYQtaQkqSb5ZNIUJvNb3Aj2em30mtowRhRuF0X6KSq1OhICHQJdT9nlK7/SLGZty
         giFFwk8CqFhwkX5FyiKUN2vOcGa6Vl5V/O/f4C8tnbnYq95cVSe5GFq9/M3dETrQLlMp
         K589qA3VHkoUfkqwCrCNibIcK7bXPxDuF/PiSjrs64uP3eej7XQyvmDjdN8XhTikKZJC
         zDug/pdUk1LPE5+WrhOd3g5q4FGMHjwKJsu0oiEZWtEVBWfL2dC805tU+5DbtNIVwTaQ
         j6LocWEMOlhb/V/XSiIwHbcjni93n3ORa7pWXDINThE4CRFmlzn1CS/22wyUmoC4I7qD
         6yMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076283; x=1796681083;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=apYIK0B9EIabk6/kmRcl4YncGA7evBYUmq8zxTfpx7w=;
        b=vSs6Xbkt64IncudpE0qp5mPaY+EZGnrHTN+1tUMk0Z9KySAdDwcdJkIwc/c0dGXDle
         gKHWn60pGVnej9WmRGmtYa0MhW3BrFAfeqjiujJJP8zVJk6Ce++xV6rlBXiu4HVSFhDO
         pN4U6PFIYLH2tGyg3n41NP6DHn7L8WQMUPfOdFLwBy6PhMDr7W6O2R31oulk/At12BSK
         1NhMS/6lXfFQ9LoEPp2Gj5M9uJMY6PflZGeI4GSP6N+Ufl/krtmuL0rG3BHpKuki1tXq
         Is4ug1mUSnTzk5vjXQ61tJ2xgudQhrpMIF0Qmvl8NDHgEE21nTmQUW1EBakm2Q0HHzxK
         UgPg==
X-Forwarded-Encrypted: i=1; AL+hErGZXf5WSdfakpumjFVW88JTqVb1ZhoOpWmDape5wC5p4eiWKn05QLq9E3DiPm4Xgm2kTMFL3Vp1Yg0hwJwBC+jA@vger.kernel.org
X-Gm-Message-State: APuU4Z9jgO0kDHQditFRCK6pCkk5AJ/fkTcNz1vvKtZdOLZq12c5/hLr
	JZCLLQPEoUJTbLCCJqp260cVYCsAJ/pdlLlg/Ee7h5uY2ZraoZoWtcxyUbEV2clIfGEo/DnJs6o
	VGaIMmFToOA==
X-Received: from dybmd42.prod.google.com ([2002:a05:7301:182a:b0:387:c02:a1bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3
 with SMTP id 5a478bee46e88-3856f14b9edmr33792044eec.11.1796076282167; Mon, 30
 Nov 2026 14:04:42 -0800 (PST)
Date: Mon, 30 Nov 2026 14:04:32 -0800
In-Reply-To: <20261130220437.4099852-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130220437.4099852-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130220437.4099852-2-irogers@google.com>
Subject: [PATCH v11 1/5] perf symbol: Fix symbols__fixup_end() for equal-start
 zero-sized aliases
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When multiple zero-sized symbols share the same start address (such as
STB_GLOBAL and STB_WEAK aliases in /proc/kallsyms), symbols__fixup_end()
previously skipped earlier entries in the equal-start group and only
updated end on the final entry before the next distinct address.

Because __dso__load_kallsyms() and ELF loaders call symbols__fixup_end()
before symbols__fixup_duplicate(), inflating only the last entry gave it
a non-zero length while leaving earlier aliases at the same address with
zero length. In choose_best_symbol(), the initial "Prefer a symbol with
non zero length" check then unconditionally selected whichever alias
happened to appear last, bypassing the STT_NOTYPE, STB_WEAK, STB_GLOBAL,
underscore-count, and arch__choose_best_symbol() heuristics (for example
dropping a global symbol when followed by a weak alias at the same
address).

Track group_start across each equal-start group in symbols__fixup_end():
when no symbol at that start address already has a non-zero size
(!addr_has_sized), synthesize end for every symbol in the group so
subsequent deduplication compares equal-length aliases using binding and
name heuristics (and so allow_aliases callers do not retain zero-length
earlier aliases). When any symbol at that address already has an
explicit non-zero size (addr_has_sized), leave zero-sized aliases at
zero as before so choose_best_symbol() continues to prefer explicitly
sized symbols.

Fixes: 432746f8e0b6 ("perf symbols: Fixup symbol sizes before picking best ones")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/symbol.c | 74 +++++++++++++++++++++++-----------------
 1 file changed, 42 insertions(+), 32 deletions(-)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index d6a841dadcad..a6f667e9dedc 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -540,7 +540,7 @@ void symbols__fixup_duplicate(struct symbols *symbols)
 /* Update zero-sized symbols using the address of the next symbol */
 void symbols__fixup_end(struct symbols *symbols, bool is_kallsyms)
 {
-	struct symbol *curr, *prev;
+	unsigned int group_start = 0;
 	bool addr_has_sized;
 
 	down_write(&symbols->lock);
@@ -551,14 +551,12 @@ void symbols__fixup_end(struct symbols *symbols, bool is_kallsyms)
 		return;
 	}
 
-	curr = symbols->symbols[0];
-	addr_has_sized = curr->end > curr->start;
+	addr_has_sized = symbols->symbols[0]->end > symbols->symbols[0]->start;
 
 	for (unsigned int i = 1; i < symbols->cnt; i++) {
-		prev = curr;
-		curr = symbols->symbols[i];
+		struct symbol *curr = symbols->symbols[i];
 
-		if (curr->start == prev->start) {
+		if (curr->start == symbols->symbols[group_start]->start) {
 			if (curr->end > curr->start)
 				addr_has_sized = true;
 			continue;
@@ -580,40 +578,52 @@ void symbols__fixup_end(struct symbols *symbols, bool is_kallsyms)
 		 * like in:
 		 *   ffffffffc1937000 T hdmi_driver_init  [snd_hda_codec_hdmi]
 		 */
-		if (!addr_has_sized && prev->end == prev->start) {
-			const char *prev_mod;
-			const char *curr_mod;
+		if (!addr_has_sized) {
+			const char *curr_mod = is_kallsyms ? strchr(curr->name, '[') : NULL;
 
-			if (!is_kallsyms) {
-				prev->end = curr->start;
-			} else {
-				prev_mod = strchr(prev->name, '[');
-				curr_mod = strchr(curr->name, '[');
-
-				/* Last kernel/module symbol mapped to end of page */
-				if (!prev_mod != !curr_mod) {
-					prev->end = roundup(prev->end + 4096, 4096);
-				/* Last symbol in the previous module */
-				} else if (prev_mod && strcmp(prev_mod, curr_mod)) {
-					prev->end = roundup(prev->end + 4096, 4096);
-				} else {
-					prev->end = curr->start;
-				}
+			for (unsigned int j = group_start; j < i; j++) {
+				struct symbol *prev = symbols->symbols[j];
 
-				/* The next module can start within that page */
-				if (prev->end > curr->start)
-					prev->end = curr->start;
+				if (prev->end != prev->start)
+					continue;
 
-				pr_debug4("%s sym:%s end:%#" PRIx64 "\n",
-					  __func__, prev->name, prev->end);
+				if (!is_kallsyms) {
+					prev->end = curr->start;
+				} else {
+					const char *prev_mod = strchr(prev->name, '[');
+
+					/* Last kernel/module symbol mapped to end of page */
+					if (!prev_mod != !curr_mod) {
+						prev->end = roundup(prev->end + 4096, 4096);
+					/* Last symbol in the previous module */
+					} else if (prev_mod && strcmp(prev_mod, curr_mod)) {
+						prev->end = roundup(prev->end + 4096, 4096);
+					} else {
+						prev->end = curr->start;
+					}
+
+					/* The next module can start within that page */
+					if (prev->end > curr->start)
+						prev->end = curr->start;
+
+					pr_debug4("%s sym:%s end:%#" PRIx64 "\n",
+						  __func__, prev->name, prev->end);
+				}
 			}
 		}
+		group_start = i;
 		addr_has_sized = curr->end > curr->start;
 	}
 
-	/* Last entry */
-	if (!addr_has_sized && curr->end == curr->start)
-		curr->end = roundup(curr->start, 4096) + 4096;
+	/* Last equal-start group */
+	if (!addr_has_sized) {
+		for (unsigned int j = group_start; j < symbols->cnt; j++) {
+			struct symbol *curr = symbols->symbols[j];
+
+			if (curr->end == curr->start)
+				curr->end = roundup(curr->start, 4096) + 4096;
+		}
+	}
 
 	up_write(&symbols->lock);
 }
-- 
2.56.1.839.g22a8290db9-goog

