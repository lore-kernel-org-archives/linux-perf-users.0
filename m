Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334774;
	b=IGp9BFtg2zbEUHfGak/uQZOEB6KaETr+R6RuREWwThGxTvQSWpvXsrWN9W3/lLIL81Rt
	 CYz3gKZ4t3NXKdVBGvrUOgRwDsCKsd3v6K/G6Zxm2iD9xD48jJ+6QavVD0POsART+AJcf
	 CKPAPtjSo3IT7Sbs7VDCIAv28Ok2e5Y+2alrVf820TdSUtrRRdYEFwhtrfEakk20oLl02
	 Lfp1YBAv08uOATQLldQPG67lO0MBMMblhRHafk/VB0pXBhcqzmAvoaoJrow/xGMhxwcX+
	 KcRqmdITPLK/aAvOGXPe9MXP308mWrd2Ru2jaFNpM7YHC5dfRcsXuA3Og2EIcyVbMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BMDed+z+z0mRB2KVlgR2qzk12ERIvtxEAU1GwCyQQew=;
	b=OsW5pFCl6/wJ1mqK2XnVeXNh/D6rVh5BDI4cFdyd+8AyMq3PcPhSfPs4TcbWwEhSby8h
	 8fek8+iQqyrEJnxD10APwk+fhfKw0rK1WF+MVAzFBepacVuAT0eByNtpo/AC85F0vxKei
	 tcB+wxKkDTuGrZpH6ogx+oAEjGbqDw9I1VlRRr6pZuaJ4c54dw4Qc8oWCfQAO4CNRMp03
	 9kbMKlg2K3ZF208ZOSa8IIx/tfj9RyTikJ/ZM0AtEaTFrSrV7fg4/R8HsnbATf2/w/ZTA
	 KhV+rAkN5bQmFl8ltsbc1xy6FubqL1mHO2sVGDDY/0k4Yed+A6f0lz4NaCuYrVmAkPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8lHCWxQ;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6BE60A260C
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6BE60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8lHCWxQ
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so381123c88.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334773; x=1796939573; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMDed+z+z0mRB2KVlgR2qzk12ERIvtxEAU1GwCyQQew=;
        b=W8lHCWxQiEEaXMRMF8zDZ17sjmtT09D3i+tuVpU5+UBJAvXwsPeoMzCjbTni8yO4LP
         8tUrjB6sT3UhhbSZosO/LlN7gn/eh6LaRU60qXhYfy2hQsKnCyaLhKtFkpKu8WzzhkJ+
         aAesusILEuSsKDwp0PxpecBxnArs8HVas9ntjKQtNuwGwm5Pl06vqUNSLjhqyq4dEoH7
         nZGm0KIaaJXEbzBi6y19s1UeLc8F2qLg0ZbUTWYf5syUdFL4pJ2V1N9Wk5eaUfH96TWB
         AmiIHusGdnsZDVM7nUKfsjgSAujHMqoziJsm0JBMTHwRt+CWXwb0XSRZC9ADW7T9d1Wf
         prcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334773; x=1796939573;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMDed+z+z0mRB2KVlgR2qzk12ERIvtxEAU1GwCyQQew=;
        b=Y5AvxAv1mw9oMbxvw6w5z4rOM5E3rBYSe7skdsbTAJUXQU1QAVaBXnN0vr7ArIp1JL
         aArTEN5JJ+sK6zhL0JUnvfYhl4IY4ZqKzBlrXIGT4ACtedq2wmO43cClNStAQvLxm5GN
         76eL4JzXI0Kae3HgRDbr48/ZBB/xUYXC52kHOQ+iV4cmv1Dh4SsB5N4hYXV+ZzxTxal0
         B6ebk3IJGVP6WOVizem6vBD2t64UmDlBriVPZkRwFNKi9HuXGkmeQBjGJPTdD6WFVYGH
         ND+gV4brWHCXRMQj8qCHnJC9DP3q7LY4aFcQbqTebW4vz7hAdVM1v0BfpRx8TcGEfLbD
         xh1g==
X-Forwarded-Encrypted: i=1; AL+hErFQyvor9t4UqqcOXaYJLZXbgyUOPeMPZIHbltIilRdcMsKiWjndEC0U8Q8ag27ZV3MNYd9VwvdPwbwai2QKT+2m@vger.kernel.org
X-Gm-Message-State: APuU4Z8kBCDeVNHiAeBFTTLfRkZ+FW31fGdMdY85RsY9HM1d08mriPnR
	2ozwnSR4p6757FCAyEkuviQJXLiExhQGjDd83nnduIAHopJX1YQY7IvzNfYZL/c4cTDchMMHPgI
	+L9NjvuXxHQ==
X-Received: from dleh3.prod.google.com ([2002:a05:701b:4343:b0:1b5:a956:86c2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:294:20b0:1b5:3417:9bc9
 with SMTP id a92af1059eb24-1b5d7233662mr169042c88.26.1796334772777; Thu, 03
 Dec 2026 13:52:52 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:20 -0800
In-Reply-To: <20261203215222.1392035-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203215222.1392035-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203215222.1392035-12-irogers@google.com>
Subject: [PATCH v2 11/13] perf bpf-filter: Copy bpf_filters in evsel__clone()
 and close on evsel__close()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Athira Rajeev <atrajeev@linux.ibm.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Howard Chu <howardchu95@gmail.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Song Liu <songliubraving@fb.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

evsel__clone() copies evsel->filter for tracepoint/hardware filters, but
left evsel->bpf_filters empty on cloned evsels. When --for-each-cgroup
clones template evsels per cgroup, the cloned evsels lost their parsed
BPF filter expressions and ran unfiltered. Add perf_bpf_filter__copy() to
deep-copy the BPF filter expression list (including OR-group children,
which perf_bpf_filter__destroy() also leaked).

In addition, separate runtime skeleton/pinned-map teardown into
perf_bpf_filter__close() (without freeing the parsed filter expressions
or another evsel's pinned_filters entries) and call it in evlist__close()
and evsel__close() for non-bperf evsels (while only clearing
evsel->bpf_skel in bpf_counter__destroy() for bperf counters that share
the bpf_skel union) so repeated runs (such as 'perf stat -r N') and
'--bpf-prog' runs release their BPF filter state cleanly.

Fixes: 56ec9457a4a2 ("perf bpf filter: Implement event sample filtering")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf-filter.c  | 57 +++++++++++++++++++++++++++++++++--
 tools/perf/util/bpf-filter.h  | 10 ++++++
 tools/perf/util/bpf_counter.c |  6 +++-
 tools/perf/util/evlist.c      |  2 ++
 tools/perf/util/evsel.c       |  4 +++
 5 files changed, 75 insertions(+), 4 deletions(-)

diff --git a/tools/perf/util/bpf-filter.c b/tools/perf/util/bpf-filter.c
index 506414e5c407..affb75e7ff85 100644
--- a/tools/perf/util/bpf-filter.c
+++ b/tools/perf/util/bpf-filter.c
@@ -515,6 +515,8 @@ int perf_bpf_filter__prepare(struct evsel *evsel, struct target *target)
 		struct pinned_filter_idx *pfi, *tmp;
 
 		list_for_each_entry_safe(pfi, tmp, &pinned_filters, list) {
+			if (pfi->evsel != evsel)
+				continue;
 			destroy_idx_hash(pfi);
 			list_del(&pfi->list);
 			free(pfi);
@@ -524,22 +526,71 @@ int perf_bpf_filter__prepare(struct evsel *evsel, struct target *target)
 	return ret;
 }
 
-int perf_bpf_filter__destroy(struct evsel *evsel)
+static void free_filter_expr_list(struct list_head *head)
 {
 	struct perf_bpf_filter_expr *expr, *tmp;
-	struct pinned_filter_idx *pfi, *pos;
+	struct perf_bpf_filter_expr *grp, *gtmp;
 
-	list_for_each_entry_safe(expr, tmp, &evsel->bpf_filters, list) {
+	list_for_each_entry_safe(expr, tmp, head, list) {
+		list_for_each_entry_safe(grp, gtmp, &expr->groups, list) {
+			list_del(&grp->list);
+			free(grp);
+		}
 		list_del(&expr->list);
 		free(expr);
 	}
+}
+
+int perf_bpf_filter__copy(struct list_head *dst, const struct list_head *src)
+{
+	const struct perf_bpf_filter_expr *expr, *grp;
+
+	list_for_each_entry(expr, src, list) {
+		struct perf_bpf_filter_expr *copy;
+
+		copy = perf_bpf_filter_expr__new(expr->term, expr->part,
+						 expr->op, expr->val);
+		if (!copy)
+			goto err;
+		list_add_tail(&copy->list, dst);
+
+		list_for_each_entry(grp, &expr->groups, list) {
+			struct perf_bpf_filter_expr *gcopy;
+
+			gcopy = perf_bpf_filter_expr__new(grp->term, grp->part,
+							  grp->op, grp->val);
+			if (!gcopy)
+				goto err;
+			list_add_tail(&gcopy->list, &copy->groups);
+		}
+	}
+	return 0;
+
+err:
+	free_filter_expr_list(dst);
+	return -ENOMEM;
+}
+
+void perf_bpf_filter__close(struct evsel *evsel)
+{
+	struct pinned_filter_idx *pfi, *pos;
+
 	sample_filter_bpf__destroy(evsel->bpf_skel);
+	evsel->bpf_skel = NULL;
 
 	list_for_each_entry_safe(pfi, pos, &pinned_filters, list) {
+		if (pfi->evsel != evsel)
+			continue;
 		destroy_idx_hash(pfi);
 		list_del(&pfi->list);
 		free(pfi);
 	}
+}
+
+int perf_bpf_filter__destroy(struct evsel *evsel)
+{
+	free_filter_expr_list(&evsel->bpf_filters);
+	perf_bpf_filter__close(evsel);
 	return 0;
 }
 
diff --git a/tools/perf/util/bpf-filter.h b/tools/perf/util/bpf-filter.h
index 818c554b91b2..cf016174bc5b 100644
--- a/tools/perf/util/bpf-filter.h
+++ b/tools/perf/util/bpf-filter.h
@@ -28,7 +28,9 @@ struct perf_bpf_filter_expr *perf_bpf_filter_expr__new(enum perf_bpf_filter_term
 						       enum perf_bpf_filter_op op,
 						       unsigned long val);
 int perf_bpf_filter__parse(struct list_head *expr_head, const char *str);
+int perf_bpf_filter__copy(struct list_head *dst, const struct list_head *src);
 int perf_bpf_filter__prepare(struct evsel *evsel, struct target *target);
+void perf_bpf_filter__close(struct evsel *evsel);
 int perf_bpf_filter__destroy(struct evsel *evsel);
 u64 perf_bpf_filter__lost_count(struct evsel *evsel);
 int perf_bpf_filter__pin(void);
@@ -45,11 +47,19 @@ static inline int perf_bpf_filter__parse(struct list_head *expr_head __maybe_unu
 		"\tPlease make sure to build with libbpf and BPF skeleton.\n");
 	return -EOPNOTSUPP;
 }
+static inline int perf_bpf_filter__copy(struct list_head *dst __maybe_unused,
+					const struct list_head *src __maybe_unused)
+{
+	return 0;
+}
 static inline int perf_bpf_filter__prepare(struct evsel *evsel __maybe_unused,
 					   struct target *target __maybe_unused)
 {
 	return -EOPNOTSUPP;
 }
+static inline void perf_bpf_filter__close(struct evsel *evsel __maybe_unused)
+{
+}
 static inline int perf_bpf_filter__destroy(struct evsel *evsel __maybe_unused)
 {
 	return -EOPNOTSUPP;
diff --git a/tools/perf/util/bpf_counter.c b/tools/perf/util/bpf_counter.c
index f3cf2ac69906..3554afa92757 100644
--- a/tools/perf/util/bpf_counter.c
+++ b/tools/perf/util/bpf_counter.c
@@ -992,9 +992,13 @@ int bpf_counter__read(struct evsel *evsel)
 
 void bpf_counter__destroy(struct evsel *evsel)
 {
+	bool is_bperf;
+
 	if (bpf_counter_skip(evsel))
 		return;
+	is_bperf = evsel__is_bperf(evsel);
 	evsel->bpf_counter_ops->destroy(evsel);
 	evsel->bpf_counter_ops = NULL;
-	evsel->bpf_skel = NULL;
+	if (is_bperf)
+		evsel->bpf_skel = NULL;
 }
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index 4a846881b4e9..00533d72027e 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -1708,6 +1708,8 @@ void evlist__close(struct evlist *evlist)
 	}
 
 	evlist__for_each_entry_reverse(evlist, evsel) {
+		if (!evsel__is_bperf(evsel))
+			perf_bpf_filter__close(evsel);
 		perf_evsel__free_fd(&evsel->core);
 		perf_evsel__free_id(&evsel->core);
 	}
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index 50d0f9e6ba25..bba42fad5117 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -581,6 +581,8 @@ struct evsel *evsel__clone(struct evsel *orig)
 		if (evsel->filter == NULL)
 			goto out_err;
 	}
+	if (perf_bpf_filter__copy(&evsel->bpf_filters, &orig->bpf_filters) < 0)
+		goto out_err;
 	if (orig->metric_id) {
 		evsel->metric_id = strdup(orig->metric_id);
 		if (evsel->metric_id == NULL)
@@ -3333,6 +3335,8 @@ void evsel__close(struct evsel *evsel)
 {
 	if (evsel__is_retire_lat(evsel))
 		evsel__tpebs_close(evsel);
+	if (!evsel__is_bperf(evsel))
+		perf_bpf_filter__close(evsel);
 	perf_evsel__close(&evsel->core);
 	perf_evsel__free_id(&evsel->core);
 }
-- 
2.56.1.915.g69d5ec7298-goog

