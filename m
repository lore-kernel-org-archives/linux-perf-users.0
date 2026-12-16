Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400407;
	b=LBEaA40ibbq67ZIyQPbK5Mct0ssm3nR6wHxdEGb7s+pb/rZujip2CIMy3s6+s/q2/Z51
	 Ix/H65O7aflGBTRgzxg8ru1hxZ4lDxX2cjAnkH4k+qlXbppHUeayV/jcq3sZmj/4bB0m9
	 k0tDdUkJnuIe1c1P69yjLSxcf8rtIt/LOpCBRFqvM1Jj3UW+LozU1c+gGKHxcA396hfJ/
	 pz2Djq0CUgNj14whLfMp9aLf+CYCEURHE7aZ5nd9N1MBz1S82wtgDKtVCzI6YoHlX6z++
	 V8e2RmKeB4IFhnLtIGLdcE8dhXyImQDYsJMDLQiaceV56tIFw7mW0tDgzEeBtLfd3cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=r9OPQqgLuvP4HShUn9Nvu6oTn5PfPR6PgDQT3B0+7/E=;
	b=Xu10Rsmv+l1h9JhpFMMSEaWdXr6wuVwde4lfZUZgS776LnpHTzY0jUMk6mcPDMeM7VYi
	 Zoksfesar42WaFRDygmmosBQ4AmyQDFioveTscPf/MxeGA82VEZ/KY+kqQjbSx/QI0SHl
	 3zJijxXY8RtiHlOwgF1lSeVxjrolWbRUBbrUo6bHo3QR+QH5h/YlNOisOmJ/USv0PDDF7
	 k4K8BRER5oqbbdJqFJMx14cf5bON6CE1PQjM+tTsrL1CwDt5PO7/fcBWCg3QV+WlK5thr
	 vdm5+5pR+UiWzwKNzi+E6iMghqSoMFVHFD8Cs+pL6yyJr6mh64A/zaKvkSfjfxitrkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oAgE9/W8";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C2D606A326
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C2D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oAgE9/W8
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so1648819eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400405; x=1798005205; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9OPQqgLuvP4HShUn9Nvu6oTn5PfPR6PgDQT3B0+7/E=;
        b=oAgE9/W8r9gMuHUK/yfKetJGDDYM2sw98DzFXk5sX/0XIxGmtCVdvGRSbBUcXEen50
         1DZOnaJHQMwHazHU2tqMeQD6WeFHPzxdDOdHBpvL6SDxzJAtzlg8gGOp2qfU+D7TaJrv
         fZ+FvU+4MgROPOyE/kL4OT60wGxdPiBgsNsu9fk6JTc/uHLhm6XLrVcXyFloiZeXj2Sj
         6KsPNfqBkk21c6UlUoT0svTIi6rSkLgpEmbGO3NdKEncWpNo0AZNu4z/M0K3L8nqBA8/
         /Bgqm/vtIqQ6tPaIKSVDwDWrF2I2pGc9Qbm2Tp+lq7cND30Tv25S6ewaNaAdAacXgwsY
         cynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400405; x=1798005205;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9OPQqgLuvP4HShUn9Nvu6oTn5PfPR6PgDQT3B0+7/E=;
        b=ytCFaWHuF1JtdoFbCpKkgmASClCzYqbGimDz/tvU0uzqta8ormh0E+GKR1/8EGrSPv
         PNY8fRCetmqF4ABAkz0qTD9A8wTpaoNl3dXZ5tUSoBr+CnyAPsOfOOesQi4mEjrtoiUR
         rvLXWVBk9KIX1oXSWHMv8GdW6/8Cv6qOIugaHPUkrIV5lcdQAxMef9TwwS8XbGeOnySi
         pAfAx40PmJDxQtCKu/Jn8XhD1ZpLeHbILlzdNzqSkuedEmdGl2y/8DAMZ3bsfBz1pdFA
         m1tzXoY8mlOBvdJ4UbHREaVbTt0yYaO/s00Iv+veBllnqf+oXYQWc6C2gpOPIRObVMFa
         pVUA==
X-Gm-Message-State: AB4q+uEjMvMcDlJ8Es7lchJ5uYTTU6e0gi2d7lyeTpGOisfG5kSgbZFv
	/oaaTXccnRAxSnQA/jisJzTLDKFcb5alAC2kqxY7VoqsfoZuBvbfY7oZ7ma7/mMZ3fexe33P6hd
	Qrm3b1A2LTQ==
X-Received: from dybml48.prod.google.com ([2002:a05:7301:1530:b0:387:f63:1a9e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:a796:20b0:369:1401:c5c2
 with SMTP id 5a478bee46e88-38a577c62bfmr976002eec.26.1797400404992; Tue, 15
 Dec 2026 21:53:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:52 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-4-irogers@google.com>
Subject: [PATCH v14 03/24] perf callchain: Fix RC_CHK comparison and make
 equal-hit tie-breaking deterministic
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

match_chain_dso_addresses() compared map__dso() pointers directly with
left_dso != right_dso and ordered distinct DSOs by raw pointer address
(left_dso < right_dso). This has two problems:
1. Under REFCNT_CHECKING=1 (e.g. ASan/LSan builds), map__dso() returns a
   reference-checking wrapper handle rather than the underlying struct
   dso pointer, so two distinct maps referencing the same DSO fail to
   match in callchains.
2. When two sibling branches in a callchain have equal hits and belong
   to different DSOs, rb_insert_callchain() preserves rb_root_in order,
   making perf report --children output depend on allocator heap order
   (which can differ across runs or between eager and lazy symbol
   loading).

Keep match_chain_dso_addresses() fast on the hot sample-ingestion and
chain_match() paths by using RC_CHK_EQUAL() and RC_CHK_ACCESS() pointer
comparisons (avoiding strcmp() on every sample frame), and break
equal-hit ties deterministically at sort time in O(N log N) without
O(D) ancestor walks:
- Compare direct sibling callchain frames via srcline (under
  CCKEY_SRCLINE), immutable dso__name() (plus long name, struct dso_id
  fields, and short name when perf_singlethreaded is true, avoiding
  unlocked reads of mutable fields against concurrent dsos->lock
  writers in perf top, before a pointer fallback), symbol start address
  or raw IP, and inlined symbol name. Because append_chain() merges
  shared prefixes, distinct siblings differ on their first frame (O(1)
  depth).
- In CHAIN_GRAPH_ABS/CHAIN_GRAPH_REL, use sibling frame comparison in
  rb_insert_callchain() on equal cumulative hits.
- In CHAIN_FLAT/CHAIN_FOLDED, prune subtrees below min_hit in
  __sort_chain_flat() (checking node->children_hit and
  callchain_cumul_hits(child)) and only build a temporary
  sibling-ordered rbtree when at least two qualifying children exist, so
  cold subtrees pay no sorting cost while equal-hit nodes enter the flat
  output tree in deterministic order using a single u64 hit comparison
  per rbtree step.

Fixes: ee756ef7491e ("perf dso: Add reference count checking and accessor functions")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 207 ++++++++++++++++++++++++++++++++++--
 1 file changed, 196 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index c904302f9683..9e78456b4e8f 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -433,6 +433,154 @@ int perf_callchain_config(const char *var, const char *value)
 	return 0;
 }
 
+static int callchain_dso_id__cmp(const struct dso_id *a, const struct dso_id *b)
+{
+	if (a->mmap2_valid != b->mmap2_valid)
+		return a->mmap2_valid < b->mmap2_valid ? -1 : 1;
+	if (a->mmap2_valid) {
+		if (a->maj != b->maj)
+			return a->maj < b->maj ? -1 : 1;
+		if (a->min != b->min)
+			return a->min < b->min ? -1 : 1;
+		if (a->ino != b->ino)
+			return a->ino < b->ino ? -1 : 1;
+	}
+	if (a->mmap2_ino_generation_valid != b->mmap2_ino_generation_valid)
+		return a->mmap2_ino_generation_valid < b->mmap2_ino_generation_valid ? -1 : 1;
+	if (a->mmap2_ino_generation_valid && a->ino_generation != b->ino_generation)
+		return a->ino_generation < b->ino_generation ? -1 : 1;
+	if (a->build_id.size != b->build_id.size)
+		return a->build_id.size < b->build_id.size ? -1 : 1;
+	if (a->build_id.size)
+		return memcmp(a->build_id.data, b->build_id.data, a->build_id.size);
+	return 0;
+}
+
+static int callchain_list__cmp(const struct callchain_list *left,
+			       const struct callchain_list *right)
+{
+	struct dso *left_dso = left->ms.map ? map__dso(left->ms.map) : NULL;
+	struct dso *right_dso = right->ms.map ? map__dso(right->ms.map) : NULL;
+	bool left_has_sym, right_has_sym;
+	bool left_inlined, right_inlined;
+	u64 left_ip, right_ip;
+	int cmp;
+
+	if (callchain_param.key == CCKEY_SRCLINE && (left->srcline || right->srcline)) {
+		if (left->srcline && right->srcline)
+			cmp = strcmp(left->srcline, right->srcline);
+		else
+			cmp = left->srcline ? -1 : 1;
+		if (cmp != 0)
+			return cmp;
+	}
+
+	if (!RC_CHK_EQUAL(left_dso, right_dso)) {
+		if (!left_dso || !right_dso)
+			return !left_dso ? -1 : 1;
+
+		/*
+		 * dso__name() is the immutable embedded name[] set in
+		 * dso__new_id() and safe to read without dsos->lock even in
+		 * multithreaded perf top. Only inspect mutable long_name,
+		 * struct dso_id, and short_name (updated under dsos->lock)
+		 * when single-threaded (e.g. perf report/diff).
+		 */
+		cmp = strcmp(dso__name(left_dso), dso__name(right_dso));
+		if (cmp != 0)
+			return cmp;
+
+		if (perf_singlethreaded) {
+			cmp = strcmp(dso__long_name(left_dso), dso__long_name(right_dso));
+			if (cmp != 0)
+				return cmp;
+
+			cmp = callchain_dso_id__cmp(dso__id_const(left_dso),
+						    dso__id_const(right_dso));
+			if (cmp != 0)
+				return cmp;
+
+			cmp = strcmp(dso__short_name(left_dso), dso__short_name(right_dso));
+			if (cmp != 0)
+				return cmp;
+		}
+
+		return RC_CHK_ACCESS(left_dso) < RC_CHK_ACCESS(right_dso) ? -1 : 1;
+	}
+
+	left_has_sym = callchain_param.key != CCKEY_ADDRESS && left->ms.sym != NULL;
+	right_has_sym = callchain_param.key != CCKEY_ADDRESS && right->ms.sym != NULL;
+	if (left_has_sym != right_has_sym)
+		return left_has_sym ? -1 : 1;
+
+	left_ip = left_has_sym ? left->ms.sym->start : left->ip;
+	right_ip = right_has_sym ? right->ms.sym->start : right->ip;
+	if (left_ip != right_ip)
+		return left_ip < right_ip ? -1 : 1;
+
+	left_inlined = left_has_sym && symbol__inlined(left->ms.sym);
+	right_inlined = right_has_sym && symbol__inlined(right->ms.sym);
+	if (left_inlined != right_inlined)
+		return left_inlined ? 1 : -1;
+	if (left_inlined) {
+		cmp = strcmp(left->ms.sym->name, right->ms.sym->name);
+		if (cmp != 0)
+			return cmp;
+	}
+
+	return 0;
+}
+
+/*
+ * Compare two sibling callchain nodes under the same parent. Because
+ * append_chain() merges shared prefixes, distinct siblings normally differ on
+ * their very first callchain_list entry, making each comparison O(1) in depth.
+ */
+static int callchain_node__cmp_val(const struct callchain_node *left,
+				   const struct callchain_node *right)
+{
+	const struct list_head *l = left->val.next;
+	const struct list_head *r = right->val.next;
+
+	while (l != &left->val && r != &right->val) {
+		const struct callchain_list *lc = list_entry(l, struct callchain_list, list);
+		const struct callchain_list *rc = list_entry(r, struct callchain_list, list);
+		int cmp = callchain_list__cmp(lc, rc);
+
+		if (cmp != 0)
+			return cmp;
+		l = l->next;
+		r = r->next;
+	}
+
+	if (l != &left->val)
+		return 1;
+	if (r != &right->val)
+		return -1;
+	return 0;
+}
+
+static void
+rb_insert_callchain_sibling(struct rb_root *root, struct callchain_node *chain)
+{
+	struct rb_node **p = &root->rb_node;
+	struct rb_node *parent = NULL;
+	struct callchain_node *rnode;
+
+	while (*p) {
+		parent = *p;
+		rnode = rb_entry(parent, struct callchain_node, rb_node);
+
+		if (callchain_node__cmp_val(chain, rnode) < 0)
+			p = &(*p)->rb_left;
+		else
+			p = &(*p)->rb_right;
+	}
+
+	rb_link_node(&chain->rb_node, parent, p);
+	rb_insert_color(&chain->rb_node, root);
+}
+
 static void
 rb_insert_callchain(struct rb_root *root, struct callchain_node *chain,
 		    enum chain_mode mode)
@@ -459,7 +607,9 @@ rb_insert_callchain(struct rb_root *root, struct callchain_node *chain,
 			break;
 		case CHAIN_GRAPH_ABS: /* Falldown */
 		case CHAIN_GRAPH_REL:
-			if (rnode_cumul < chain_cumul)
+			if (rnode_cumul < chain_cumul ||
+			    (rnode_cumul == chain_cumul &&
+			     callchain_node__cmp_val(rnode, chain) > 0))
 				p = &(*p)->rb_left;
 			else
 				p = &(*p)->rb_right;
@@ -478,15 +628,46 @@ static void
 __sort_chain_flat(struct rb_root *rb_root, struct callchain_node *node,
 		  u64 min_hit)
 {
-	struct rb_node *n;
-	struct callchain_node *child;
+	struct rb_node *root_in = node->rb_root_in.rb_node;
 
-	n = rb_first(&node->rb_root_in);
-	while (n) {
-		child = rb_entry(n, struct callchain_node, rb_node_in);
-		n = rb_next(n);
+	if (root_in && node->children_hit && node->children_hit >= min_hit) {
+		struct callchain_node *first = NULL;
+		struct rb_root sorted_children = RB_ROOT;
+		struct rb_node *n;
 
-		__sort_chain_flat(rb_root, child, min_hit);
+		/*
+		 * Skip subtrees below @min_hit. Only build a temporary
+		 * sibling-ordered rbtree when at least two qualifying children
+		 * exist, so equal-hit nodes enter @rb_root in deterministic
+		 * order without O(D) walks during rb_insert_callchain().
+		 */
+		for (n = rb_first(&node->rb_root_in); n; n = rb_next(n)) {
+			struct callchain_node *child =
+				rb_entry(n, struct callchain_node, rb_node_in);
+			u64 child_hits = callchain_cumul_hits(child);
+
+			if (!child_hits || child_hits < min_hit)
+				continue;
+			if (!first) {
+				first = child;
+			} else {
+				if (RB_EMPTY_ROOT(&sorted_children))
+					rb_insert_callchain_sibling(&sorted_children, first);
+				rb_insert_callchain_sibling(&sorted_children, child);
+			}
+		}
+
+		if (!RB_EMPTY_ROOT(&sorted_children)) {
+			while ((n = rb_first(&sorted_children)) != NULL) {
+				struct callchain_node *child =
+					rb_entry(n, struct callchain_node, rb_node);
+
+				rb_erase(n, &sorted_children);
+				__sort_chain_flat(rb_root, child, min_hit);
+			}
+		} else if (first) {
+			__sort_chain_flat(rb_root, first, min_hit);
+		}
 	}
 
 	if (node->hit && node->hit >= min_hit)
@@ -772,11 +953,15 @@ static enum match_result match_chain_dso_addresses(struct map *left_map, u64 lef
 	struct dso *left_dso = left_map ? map__dso(left_map) : NULL;
 	struct dso *right_dso = right_map ? map__dso(right_map) : NULL;
 
-	if (left_dso != right_dso)
-		return left_dso < right_dso ? MATCH_LT : MATCH_GT;
+	if (!RC_CHK_EQUAL(left_dso, right_dso)) {
+		if (!left_dso || !right_dso)
+			return !left_dso ? MATCH_LT : MATCH_GT;
+
+		return RC_CHK_ACCESS(left_dso) < RC_CHK_ACCESS(right_dso) ? MATCH_LT : MATCH_GT;
+	}
 
 	if (left_ip != right_ip)
- 		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
+		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
 
 	return MATCH_EQ;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

