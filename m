Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966038;
	b=xDLsuhB/Gb1gnyE+KTtM2ngZ71iSdgtP/jKzOrfLB7u6HIEyj76xFAubtF6Pe8+y387E
	 VD0QGMAkZma8gOx9xLbnZ0nx2XwsDpvRB/MK6VVLfE5IMkoTPotd0AFFRd9ihyR4bjQ9K
	 YDnz+WAGypgytTo0l2/G5Nkxn+nn1cH+/HsoxBY9c2funiHqWv3GQspBHIdS5Re5wb9nX
	 5RxTJfinXMefJb0e6Q9v1a+pkqo4wfkw+mF7rRQf5AsAXuZAEi9FMrDV459gufUzXncfz
	 EcCODt6R4BI4rrFnzLjzUdTbHjSsdk2WcHsYepKuVDohkdp6YyY3hqW3LdquP6QDgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966038;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebpFZ/2RClkeOmAAmw16QRcxcT590gEvXvA0P2/pv48=;
	b=p/Zh5FBULBj7vE+vT/YNGeA5gAfFRMXeOx1u52Yokistc3D4uLMMfdUzYCzF4wzWA7dY
	 cbQzWMiD1qoiyGmjsTO/vhSVbmdeSQKnWgemqp5EVGf8WOORkJQZPFnhT0FKSTnANmTVU
	 gFu5nsqZhSiCRWcuvT2+zZgucIAfSWGb/Ma9O/74sbH6zjHdseeIzyfvnVaVgFR39SrgF
	 A3eUP2zLXZx5h5jXSTzkydbgAiR8HKa//nBZZQPY7rCVcJ7DNZa91P5WZx1G8eG+U6SRh
	 gKS4Adgi4fdjtxZD0WvhnuWp88uINIlOoffCUkRtdUz5M6hAu/FOTl/IrRs+ibwXbgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZwxOPNVN;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F9F606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 05:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZwxOPNVN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796966037; x=1828502037;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ebpFZ/2RClkeOmAAmw16QRcxcT590gEvXvA0P2/pv48=;
  b=ZwxOPNVN0ISB156cK4IBbgINEPTm1hmg9UlxK9+CKXvOtnamUxehC7I7
   j6T4Q4oxaoAcBY9f5xrG5p8Db0NQnN22q71FZeFHMF9Mh2woUATpaOM6/
   5I/lueI7ochgCdnkUAuJUjFHslCZvlC8lJZwGa3P7cUtwBwW2wu61znjr
   IiqlSPEiH5yEY32OYnYJivO2ZiGZuLjRg8rXjVhYgp602JYo4PDdMogy4
   9XDE3XFjqdfcwU1U3lf187faQyHoJtiEjNAPDDwE67ibNEv+b7feDpPeC
   Buo6ouujTU3bwLAThgewSAKyz8d3Pxd2rj9bM43sEZZAV72dDH0C+JdXG
   Q==;
X-CSE-ConnectionGUID: Mashyx9kRJiSbmJvW1l3kg==
X-CSE-MsgGUID: WjSGoQTxRsWD+E7n0TY3SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6055639"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6055639"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:13:57 -0800
X-CSE-ConnectionGUID: g20W8gsjQFGCJadOh57KEQ==
X-CSE-MsgGUID: Gb9oYQUrQr2nsEW+SGHTCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15655253"
Received: from tassilo.jf.intel.com ([10.54.38.190])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:13:57 -0800
From: Andi Kleen <ak@linux.intel.com>
To: acme@kernel.org
Cc: namhyung@kernel.org,
	linux-perf-users@vger.kernel.org,
	Andi Kleen <ak@kernel.org>
Subject: [PATCH v1 2/2] perf diff: Show branch details and add --asm and --br-cntr to --stream
Date: Thu, 10 Dec 2026 21:13:50 -0800
Message-ID: <20261211051350.2708575-2-ak@linux.intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211051350.2708575-1-ak@linux.intel.com>
References: <20261211051350.2708575-1-ak@linux.intel.com>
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

From: Andi Kleen <ak@kernel.org>

Show LBR branch details (branch type, misprediction rate/counts, abort
rate, per-branch cycles with running total, and basic-block IPC) in
perf diff --stream output, and add optional basic-block disassembly and
branch counter display.

Add two options to perf diff (for use with --stream):
- --asm: show the disassembled basic-block instruction sequence for each
  branch (like perf script -F +brstackinsn), using grab_bb() and
  perf_insn__fprintf_asm() from util/print_insn.c.
- --br-cntr: show LBR branch counter events when recorded with branch
  counters.

Track mispred_count, from_count, and per-branch br_cntr counters in
struct callchain_list, propagate branch_stack_cntr through
thread__resolve_callchain_sample() and remove_loops(), and compute
column widths dynamically in stream reporting. Add a shell test in
tests/shell/diff.sh covering --stream --asm and branch flags output.

Before:

  $ perf diff --stream d1.data d2.data
  ...
  hot chain 1:
             cycles: 112, hits: 1.80%
           --------------------------
                     do_lookup_x ??:0
                     do_lookup_x ??:0
                     do_lookup_x ??:0
                     do_lookup_x ??:0
                     check_match ??:0
            strcmp strcmp-sse2.S:2120
            strcmp strcmp-sse2.S:2104

After:

  $ perf diff --stream d1.data d2.data
  ...
  hot chain 1:
                                           cycles: 112, hits: 1.80%
                                         --------------------------
                           do_lookup_x ??:0 (4 cycles [4] 5.00 IPC)
                  do_lookup_x ??:0 (COND_FWD) [mispred: 0.0% (0/1)]
                           do_lookup_x ??:0 (2 cycles [6] 4.50 IPC)
                    do_lookup_x ??:0 (UNCOND) [mispred: 0.0% (0/1)]
                          check_match ??:0 (3 cycles [12] 4.00 IPC)
                 strcmp strcmp-sse2.S:2120 (5 cycles [17] 1.00 IPC)
  strcmp strcmp-sse2.S:2104 (COND_FWD CROSS_4K) [mispred: 0.0% (0/1)]

  $ perf diff --stream --asm d1.data d2.data
  ...
  hot chain 1:
                                                  cycles: 107, hits: 3.11%
                                                --------------------------
  do_lookup_x ??:0 (COND_FWD COND_BWD UNCOND CROSS_4K) [mispred: 42.9% (3/7)]
                                do_lookup_x ??:0 (53 cycles [53] 0.40 IPC)
          00007f71b7807138  movl %r14d, %eax
          00007f71b780713b  xorl %edx, %edx
          00007f71b780713d  divl %edi
          ...

Signed-off-by: Andi Kleen <ak@kernel.org>
---
 tools/perf/Documentation/perf-diff.txt |  14 +-
 tools/perf/builtin-diff.c              |  37 +-
 tools/perf/tests/shell/diff.sh         |  54 +++
 tools/perf/util/callchain.c            | 116 ++++++-
 tools/perf/util/callchain.h            |   5 +
 tools/perf/util/evlist.c               |  15 +-
 tools/perf/util/machine.c              |  21 +-
 tools/perf/util/stream.c               | 454 +++++++++++++++++++++++--
 tools/perf/util/stream.h               |   9 +-
 9 files changed, 663 insertions(+), 62 deletions(-)

diff --git a/tools/perf/Documentation/perf-diff.txt b/tools/perf/Documentation/perf-diff.txt
index 8e4a3f093135..cf731a662670 100644
--- a/tools/perf/Documentation/perf-diff.txt
+++ b/tools/perf/Documentation/perf-diff.txt
@@ -187,7 +187,19 @@ OPTIONS
 
 --stream::
 	Enable hot streams comparison. Stream can be a callchain which is
-	aggregated by the branch records from samples.
+	aggregated by the branch records from samples. Displays branch type,
+	misprediction rate/counts, per-branch cycles with running cycle count,
+	and IPC from LBR branch flags when available.
+
+--asm::
+	Show disassembled basic-block instruction sequences for each branch
+	in hot streams comparison (like perf script -F +brstackinsn). Must be
+	used together with --stream.
+
+--br-cntr::
+	Show LBR branch counter events (when recorded with branch counters)
+	for each entry in hot streams comparison. Must be used together
+	with --stream.
 
 COMPARISON
 ----------
diff --git a/tools/perf/builtin-diff.c b/tools/perf/builtin-diff.c
index 9fa8e900637b..fec62208a74a 100644
--- a/tools/perf/builtin-diff.c
+++ b/tools/perf/builtin-diff.c
@@ -45,6 +45,7 @@ struct perf_diff {
 	int				 range_num;
 	bool				 has_br_stack;
 	bool				 stream;
+	struct stream_report_opts	 stream_opts;
 };
 
 /* Diff command specific HPP columns. */
@@ -1030,7 +1031,7 @@ static int process_base_stream(struct data__file *data_base,
 			return -1;
 
 		evsel_streams__match(es_base, es_pair);
-		evsel_streams__report(es_base, es_pair);
+		evsel_streams__report(es_base, es_pair, &pdiff.stream_opts);
 	}
 
 	return 0;
@@ -1154,6 +1155,7 @@ static int check_file_brstack(void)
 		has_br_stack = perf_header__has_feat(&d->session->header,
 						     HEADER_BRANCH_STACK);
 		perf_session__delete(d->session);
+		d->session = NULL;
 		if (!has_br_stack)
 			return 0;
 	}
@@ -1296,6 +1298,12 @@ static const struct option options[] = {
 		   "only consider symbols in these tids"),
 	OPT_BOOLEAN(0, "stream", &pdiff.stream,
 		    "Enable hot streams comparison."),
+	OPT_BOOLEAN(0, "asm", &pdiff.stream_opts.show_asm,
+		    "Show disassembled instructions in hot streams comparison "
+		    "- WARNING: use only with --stream."),
+	OPT_BOOLEAN(0, "br-cntr", &pdiff.stream_opts.show_br_cntr,
+		    "Show LBR branch counter events in hot streams comparison "
+		    "- WARNING: use only with --stream."),
 	OPT_END()
 };
 
@@ -1970,20 +1978,28 @@ int cmd_diff(int argc, const char **argv)
 	if (pdiff.stream)
 		compute = COMPUTE_STREAM;
 
+	if ((pdiff.stream_opts.show_asm || pdiff.stream_opts.show_br_cntr) &&
+	    (compute != COMPUTE_STREAM))
+		usage_with_options(diff_usage, options);
+	if (compute == COMPUTE_STREAM) {
+		annotation_options__init();
+		annotation_config__init();
+	}
 	symbol__annotation_init();
 
+	ret = -1;
 	if (symbol__init(NULL) < 0)
-		return -1;
+		goto out;
 
 	if (data_init(argc, argv) < 0)
-		return -1;
+		goto out;
 
 	if (check_file_brstack() < 0)
-		return -1;
+		goto out;
 
 	if ((compute == COMPUTE_CYCLES || compute == COMPUTE_STREAM)
 	    && !pdiff.has_br_stack) {
-		return -1;
+		goto out;
 	}
 
 	if (compute == COMPUTE_STREAM) {
@@ -1997,17 +2013,22 @@ int cmd_diff(int argc, const char **argv)
 		sort_order = "srcline,symbol,dso";
 	} else {
 		if (ui_init() < 0)
-			return -1;
+			goto out;
 
 		sort__mode = SORT_MODE__DIFF;
 	}
 
-	if (setup_sorting(/*evlist=*/NULL, perf_session__env(data__files[0].session)) < 0)
+	if (setup_sorting(/*evlist=*/NULL,
+			  data__files[0].session ? perf_session__env(data__files[0].session) : NULL) < 0)
 		usage_with_options(diff_usage, options);
 
 	setup_pager();
 
 	sort__setup_elide(NULL);
 
-	return __cmd_diff();
+	ret = __cmd_diff();
+out:
+	if (compute == COMPUTE_STREAM)
+		annotation_options__exit();
+	return ret;
 }
diff --git a/tools/perf/tests/shell/diff.sh b/tools/perf/tests/shell/diff.sh
index 5bddb0616633..4c3c9dc40183 100755
--- a/tools/perf/tests/shell/diff.sh
+++ b/tools/perf/tests/shell/diff.sh
@@ -296,6 +296,58 @@ test_options() {
   echo "Diff options test [Success]"
 }
 
+test_stream_asm_and_br_flags() {
+  echo "Stream asm and branch flags diff test"
+  if ! perf record -e cycles:u -j any,save_type -o "${perfdata1}" -- perf test -w brstack 100000 2> /dev/null
+  then
+    echo "Stream asm and branch flags diff test [Skipped: LBR not supported]"
+    return
+  fi
+  if ! perf record -e cycles:u -j any,save_type -o "${perfdata2}" -- perf test -w brstack 100000 2> /dev/null
+  then
+    echo "Stream asm and branch flags diff test [Failed record]"
+    err=1
+    return
+  fi
+  out=$(perf diff --stream --asm "${perfdata1}" "${perfdata2}")
+  if ! echo "${out}" | grep -q "mispred:"
+  then
+    echo "Stream asm and branch flags diff test [Failed missing mispred]"
+    err=1
+    return
+  fi
+  if ! echo "${out}" | grep -Eq "\((COND_FWD|COND_BWD|UNCOND|IND|CALL|IND_CALL|RET|SYSCALL|SYSRET|IRQ|SERROR|NO_TX|IN_TX|ABORT_TX)"
+  then
+    echo "Stream asm and branch flags diff test [Failed missing branch type]"
+    err=1
+    return
+  fi
+  if echo "${out}" | grep -q "cycles \["
+  then
+    if ! echo "${out}" | grep -Eq "cycles \[[0-9]+\]"
+    then
+      echo "Stream asm and branch flags diff test [Failed malformed running cycles]"
+      err=1
+      return
+    fi
+    if ! echo "${out}" | grep -q "IPC)"
+    then
+      echo "Stream asm and branch flags diff test [Failed missing IPC]"
+      err=1
+      return
+    fi
+  fi
+  # --asm prints basic-block instructions as "<16-hex-ip>  <insn>" (or
+  # "insn: <hex bytes>" when built without capstone)
+  if ! echo "${out}" | grep -Eq "[0-9a-f]{16}  (insn: [0-9a-f]{2}|jmp|je|jne|jb|jae|jg|jl|jle|jge|call|ret|mov|add|sub|cmp|test|endbr|lea|push|pop|xor|and|or|nop|b|bl|blr|cbz|cbnz)"
+  then
+    echo "Stream asm and branch flags diff test [Failed missing asm]"
+    err=1
+    return
+  fi
+  echo "Stream asm and branch flags diff test [Success]"
+}
+
 test_two_files
 test_three_files
 
@@ -305,5 +357,7 @@ else
   echo "Diff options test [Skipped: recordings incomplete]"
 fi
 
+test_stream_asm_and_br_flags
+
 cleanup
 exit $err
diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..ca6b54ae18d2 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -29,6 +29,10 @@
 #include "machine.h"
 #include "map.h"
 #include "callchain.h"
+#include "env.h"
+#include "annotate.h"
+#include "evlist.h"
+#include "evsel.h"
 #include "branch.h"
 #include "record.h"
 #include "symbol.h"
@@ -627,6 +631,52 @@ create_child(struct callchain_node *parent, bool inherit_children)
 /*
  * Fill the node with callchain values
  */
+static int callchain_list__account_br_cntr(struct callchain_list *call,
+					   struct evsel *evsel, u64 br_cntr)
+{
+	struct evsel *leader;
+	struct perf_env *env;
+	unsigned int br_cntr_nr, base, total_nr, i, width;
+	u64 mask;
+
+	if (!evsel || !evsel->evlist || !br_cntr)
+		return 0;
+
+	leader = evsel__leader(evsel);
+	if (!leader || leader->br_cntr_nr <= 0)
+		return 0;
+
+	total_nr = evlist__nr_br_cntr(evsel->evlist);
+	env = evsel__env(evsel);
+	if (!total_nr || !env)
+		return 0;
+
+	perf_env__find_br_cntr_info(env, NULL, &width);
+	if (!width || width >= 64)
+		return 0;
+
+	if (!call->br_cntr) {
+		call->br_cntr = calloc(total_nr, sizeof(u64));
+		if (!call->br_cntr)
+			return -ENOMEM;
+		call->br_cntr_nr = total_nr;
+	}
+
+	br_cntr_nr = leader->br_cntr_nr;
+	base = leader->br_cntr_idx;
+	mask = (1ULL << width) - 1;
+	for (i = 0; i < br_cntr_nr && (base + i) < total_nr &&
+	     i * width < 64; i++) {
+		u64 cntr = (br_cntr >> (i * width)) & mask;
+
+		call->br_cntr[base + i] += cntr;
+		if (cntr == mask)
+			call->br_cntr[base + i] |= ANNOTATION__BR_CNTR_SATURATED_FLAG;
+	}
+
+	return 0;
+}
+
 static int
 fill_node(struct callchain_node *node, struct callchain_cursor *cursor)
 {
@@ -671,6 +721,9 @@ fill_node(struct callchain_node *node, struct callchain_cursor *cursor)
 				if (cursor_node->branch_flags.predicted)
 					call->predicted_count = 1;
 
+				if (cursor_node->branch_flags.mispred)
+					call->mispred_count = 1;
+
 				if (cursor_node->branch_flags.abort)
 					call->abort_count = 1;
 
@@ -688,6 +741,15 @@ fill_node(struct callchain_node *node, struct callchain_cursor *cursor)
 					cursor_node->branch_flags.cycles;
 				call->iter_count = cursor_node->nr_loop_iter;
 				call->iter_cycles = cursor_node->iter_cycles;
+				call->from_count = 1;
+				if (callchain_list__account_br_cntr(call,
+								    cursor->evsel,
+								    cursor_node->br_cntr) < 0) {
+					map_symbol__exit(&call->ms);
+					zfree(&call->brtype_stat);
+					free(call);
+					return -ENOMEM;
+				}
 			}
 		}
 
@@ -717,6 +779,7 @@ add_child(struct callchain_node *parent,
 			list_del_init(&call->list);
 			map_symbol__exit(&call->ms);
 			zfree(&call->brtype_stat);
+			zfree(&call->br_cntr);
 			free(call);
 		}
 		free(new);
@@ -782,7 +845,8 @@ static enum match_result match_chain_dso_addresses(struct map *left_map, u64 lef
 }
 
 static enum match_result match_chain(struct callchain_cursor_node *node,
-				     struct callchain_list *cnode)
+				     struct callchain_list *cnode,
+				     struct evsel *evsel)
 {
 	enum match_result match = MATCH_ERROR;
 
@@ -839,6 +903,9 @@ static enum match_result match_chain(struct callchain_cursor_node *node,
 			if (node->branch_flags.predicted)
 				cnode->predicted_count++;
 
+			if (node->branch_flags.mispred)
+				cnode->mispred_count++;
+
 			if (node->branch_flags.abort)
 				cnode->abort_count++;
 
@@ -852,6 +919,9 @@ static enum match_result match_chain(struct callchain_cursor_node *node,
 			 */
 			if (cnode->brtype_stat && cnode->brtype_stat->branch_to)
 				cnode->brtype_stat->branch_to = false;
+			if (callchain_list__account_br_cntr(cnode, evsel,
+							    node->br_cntr) < 0)
+				return MATCH_ERROR;
 			cnode->cycles_count += node->branch_flags.cycles;
 			cnode->iter_count += node->nr_loop_iter;
 			cnode->iter_cycles += node->iter_cycles;
@@ -926,7 +996,7 @@ split_add_child(struct callchain_node *parent,
 		cnode = list_first_entry(&first->val, struct callchain_list,
 					 list);
 
-		if (match_chain(node, cnode) == MATCH_LT)
+		if (match_chain(node, cnode, cursor->evsel) == MATCH_LT)
 			pp = &p->rb_left;
 		else
 			pp = &p->rb_right;
@@ -1016,7 +1086,7 @@ append_chain(struct callchain_node *root,
 		if (!node)
 			break;
 
-		cmp = match_chain(node, cnode);
+		cmp = match_chain(node, cnode, cursor->evsel);
 		if (cmp != MATCH_EQ)
 			break;
 
@@ -1025,12 +1095,15 @@ append_chain(struct callchain_node *root,
 		callchain_cursor_advance(cursor);
 	}
 
-	/* matches not, relay no the parent */
-	if (!found) {
-		WARN_ONCE(cmp == MATCH_ERROR, "Chain comparison error\n");
+	if (cmp == MATCH_ERROR) {
+		WARN_ONCE(1, "Chain comparison error\n");
 		return cmp;
 	}
 
+	/* matches not, relay no the parent */
+	if (!found)
+		return cmp;
+
 	matches = cursor->pos - start;
 
 	/* we match only a part of the node. Split it and add the new chain */
@@ -1099,6 +1172,7 @@ merge_chain_branch(struct callchain_cursor *cursor,
 		map_symbol__exit(&ms);
 		map_symbol__exit(&list->ms);
 		zfree(&list->brtype_stat);
+		zfree(&list->br_cntr);
 		free(list);
 	}
 
@@ -1156,6 +1230,7 @@ int callchain_cursor_append(struct callchain_cursor *cursor,
 	node->nr_loop_iter = nr_loop_iter;
 	node->iter_cycles = iter_cycles;
 	node->srcline = srcline;
+	node->br_cntr = 0;
 
 	if (flags)
 		memcpy(&node->branch_flags, flags,
@@ -1551,6 +1626,7 @@ static void free_callchain_node(struct callchain_node *node)
 		list_del_init(&list->list);
 		map_symbol__exit(&list->ms);
 		zfree(&list->brtype_stat);
+		zfree(&list->br_cntr);
 		free(list);
 	}
 
@@ -1558,6 +1634,7 @@ static void free_callchain_node(struct callchain_node *node)
 		list_del_init(&list->list);
 		map_symbol__exit(&list->ms);
 		zfree(&list->brtype_stat);
+		zfree(&list->br_cntr);
 		free(list);
 	}
 
@@ -1636,6 +1713,19 @@ int callchain_node__make_parent_list(struct callchain_node *node)
 				goto out;
 			*new = *chain;
 			new->has_children = false;
+			new->br_cntr = NULL;
+			new->br_cntr_nr = 0;
+			if (chain->br_cntr && chain->br_cntr_nr > 0) {
+				new->br_cntr = calloc(chain->br_cntr_nr,
+						      sizeof(*new->br_cntr));
+				if (!new->br_cntr) {
+					free(new);
+					goto out;
+				}
+				memcpy(new->br_cntr, chain->br_cntr,
+				       chain->br_cntr_nr * sizeof(*new->br_cntr));
+				new->br_cntr_nr = chain->br_cntr_nr;
+			}
 			map_symbol__copy(&new->ms, &chain->ms);
 			list_add_tail(&new->list, &head);
 		}
@@ -1659,6 +1749,7 @@ int callchain_node__make_parent_list(struct callchain_node *node)
 		list_del_init(&chain->list);
 		map_symbol__exit(&chain->ms);
 		zfree(&chain->brtype_stat);
+		zfree(&chain->br_cntr);
 		free(chain);
 	}
 	return -ENOMEM;
@@ -1708,7 +1799,7 @@ int callchain_cursor__copy(struct callchain_cursor *dst,
 
 	callchain_cursor_reset(dst);
 	callchain_cursor_commit(src);
-
+	dst->evsel = src->evsel;
 	while (true) {
 		struct callchain_cursor_node *node;
 
@@ -1720,9 +1811,16 @@ int callchain_cursor__copy(struct callchain_cursor *dst,
 					     node->branch, &node->branch_flags,
 					     node->nr_loop_iter,
 					     node->iter_cycles,
-					     node->branch_from, node->srcline);
+					     node->branch_from,
+					     node->srcline);
 		if (rc)
 			break;
+		if (node->br_cntr) {
+			struct callchain_cursor_node *dst_node =
+				container_of(dst->last, struct callchain_cursor_node, next);
+
+			dst_node->br_cntr = node->br_cntr;
+		}
 
 		callchain_cursor_advance(src);
 	}
@@ -1740,7 +1838,7 @@ void callchain_cursor_reset(struct callchain_cursor *cursor)
 
 	cursor->nr = 0;
 	cursor->last = &cursor->first;
-
+	cursor->evsel = NULL;
 	for (node = cursor->first; node != NULL; node = node->next)
 		map_symbol__exit(&node->ms);
 }
diff --git a/tools/perf/util/callchain.h b/tools/perf/util/callchain.h
index 23f59b389799..e4d66632192c 100644
--- a/tools/perf/util/callchain.h
+++ b/tools/perf/util/callchain.h
@@ -128,7 +128,10 @@ struct callchain_list {
 	u64			iter_cycles;
 	struct branch_type_stat *brtype_stat;
 	u64			predicted_count;
+	u64			mispred_count;
 	u64			abort_count;
+	int			br_cntr_nr;
+	u64			*br_cntr;
 	struct /* for TUI */ {
 		bool		unfolded;
 		bool		has_children;
@@ -151,6 +154,7 @@ struct callchain_cursor_node {
 	bool				branch;
 	struct branch_flags		branch_flags;
 	u64				branch_from;
+	u64				br_cntr;
 	int				nr_loop_iter;
 	u64				iter_cycles;
 	struct callchain_cursor_node	*next;
@@ -167,6 +171,7 @@ struct callchain_cursor {
 	struct callchain_cursor_node	**last;
 	u64				pos;
 	struct callchain_cursor_node	*curr;
+	struct evsel			*evsel;
 };
 
 static inline void callchain_init(struct callchain_root *root)
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..98ae785b66c1 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -1596,19 +1596,18 @@ evlist__find_dup_event_from_prev(struct evlist *evlist, struct evsel *event)
  * which requires the branch counter > MAX_NR_ABBR_NAME,
  * return NA.
  */
-static void evlist__new_abbr_name(char *name)
+static void evlist__new_abbr_name(char *name, int *idx)
 {
-	static int idx;
-	int i = idx / 26;
+	int i = *idx / 26;
 
-	if (idx >= MAX_NR_ABBR_NAME) {
+	if (*idx >= MAX_NR_ABBR_NAME) {
 		name[0] = 'N';
 		name[1] = 'A';
 		name[2] = '\0';
 		return;
 	}
 
-	name[0] = 'A' + (idx % 26);
+	name[0] = 'A' + (*idx % 26);
 
 	if (!i)
 		name[1] = '\0';
@@ -1617,13 +1616,13 @@ static void evlist__new_abbr_name(char *name)
 		name[2] = '\0';
 	}
 
-	idx++;
+	(*idx)++;
 }
 
 void evlist__update_br_cntr(struct evlist *evlist)
 {
 	struct evsel *evsel, *dup;
-	int i = 0;
+	int i = 0, idx = 0;
 
 	evlist__for_each_entry(evlist, evsel) {
 		if (evsel->core.attr.branch_sample_type & PERF_SAMPLE_BRANCH_COUNTERS) {
@@ -1634,7 +1633,7 @@ void evlist__update_br_cntr(struct evlist *evlist)
 			if (dup)
 				memcpy(evsel->abbr_name, dup->abbr_name, 3 * sizeof(char));
 			else
-				evlist__new_abbr_name(evsel->abbr_name);
+				evlist__new_abbr_name(evsel->abbr_name, &idx);
 		}
 	}
 	evlist__set_nr_br_cntr(evlist, i);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 5fbc5941a2bc..cbc3d2597997 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -2387,7 +2387,7 @@ static void save_iterations(struct iterations *iter,
 #define PERF_MAX_BRANCH_DEPTH 127
 
 /* Remove loops. */
-static int remove_loops(struct branch_entry *l, int nr,
+static int remove_loops(struct branch_entry *l, u64 *br_cntr, int nr,
 			struct iterations *iter)
 {
 	int i, j, off;
@@ -2423,6 +2423,9 @@ static int remove_loops(struct branch_entry *l, int nr,
 
 					memmove(l + i, l + i + off,
 						j * sizeof(*l));
+					if (br_cntr)
+						memmove(br_cntr + i, br_cntr + i + off,
+							j * sizeof(*br_cntr));
 				}
 
 				nr -= off;
@@ -2939,6 +2942,8 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 		int nr = min(max_stack, (int)branch->nr);
 		struct branch_entry be[nr];
 		struct iterations iter[nr];
+		u64 br_cntr_arr[nr];
+		u64 *br_cntr = sample->branch_stack_cntr ? br_cntr_arr : NULL;
 
 		if (branch->nr > PERF_MAX_BRANCH_DEPTH) {
 			pr_warning("corrupted branch chain. skipping...\n");
@@ -2948,6 +2953,8 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 		for (i = 0; i < nr; i++) {
 			if (callchain_param.order == ORDER_CALLEE) {
 				be[i] = entries[i];
+				if (br_cntr)
+					br_cntr[i] = sample->branch_stack_cntr[i];
 
 				if (chain == NULL)
 					continue;
@@ -2965,13 +2972,17 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 				else if (be[i].from < chain->ips[first_call] &&
 				    be[i].from >= chain->ips[first_call] - 8)
 					first_call++;
-			} else
+			} else {
 				be[i] = entries[branch->nr - i - 1];
+				if (br_cntr)
+					br_cntr[i] = sample->branch_stack_cntr[branch->nr - i - 1];
+			}
 		}
 
 		memset(iter, 0, sizeof(struct iterations) * nr);
-		nr = remove_loops(be, nr, iter);
+		nr = remove_loops(be, br_cntr, nr, iter);
 
+		cursor->evsel = evsel;
 		for (i = 0; i < nr; i++) {
 			err = add_callchain_ip(thread, cursor, parent,
 					       root_al,
@@ -2980,10 +2991,14 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 					       NULL, be[i].from, symbols);
 
 			if (!err) {
+				struct callchain_cursor_node **before = cursor->last;
+
 				err = add_callchain_ip(thread, cursor, parent, root_al,
 						       NULL, be[i].from,
 						       true, &be[i].flags,
 						       &iter[i], 0, symbols);
+				if (!err && br_cntr && br_cntr[i] && cursor->last != before && *before)
+					(*before)->br_cntr = br_cntr[i];
 			}
 			if (err == -EINVAL)
 				break;
diff --git a/tools/perf/util/stream.c b/tools/perf/util/stream.c
index 7bccd2378344..3e2303b2fab0 100644
--- a/tools/perf/util/stream.c
+++ b/tools/perf/util/stream.c
@@ -6,12 +6,23 @@
  */
 
 #include <inttypes.h>
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <linux/zalloc.h>
+#include "annotate.h"
 #include "debug.h"
+#include "disasm.h"
+#include "dump-insn.h"
 #include "hist.h"
+#include "machine.h"
+#include "map.h"
+#include "maps.h"
+#include "print_insn.h"
 #include "sort.h"
 #include "stream.h"
+#include "symbol.h"
+#include "thread.h"
 #include "evlist.h"
 
 static void evsel_streams__delete(struct evsel_streams *es, int nr_evsel)
@@ -217,17 +228,341 @@ void evsel_streams__match(struct evsel_streams *es_base,
 	}
 }
 
+static void stream_dump_insn(struct perf_insn *x, uint64_t ip,
+			     u8 *inbuf, int inlen, int *lenp,
+			     char *bf, size_t bfsize)
+{
+	FILE *fp;
+
+	bf[0] = '\0';
+	fp = fmemopen(bf, bfsize, "w");
+	if (!fp) {
+		scnprintf(bf, bfsize, "%s", dump_insn(x, ip, inbuf, inlen, lenp));
+		return;
+	}
+
+	perf_insn__fprintf_asm(x, ip, inbuf, inlen, lenp, true, fp);
+	fclose(fp);
+}
+
+struct stream_asm_lines {
+	char **lines;
+	int nr;
+	int cap;
+};
+
+static void stream_asm_lines__exit(struct stream_asm_lines *sal)
+{
+	for (int i = 0; i < sal->nr; i++)
+		free(sal->lines[i]);
+	zfree(&sal->lines);
+	sal->nr = 0;
+	sal->cap = 0;
+}
+
+static int stream_asm_lines__push(struct stream_asm_lines *sal, const char *line)
+{
+	char *dup;
+
+	if (sal->nr == sal->cap) {
+		int new_cap = sal->cap ? sal->cap * 2 : 16;
+		char **tmp = realloc(sal->lines, new_cap * sizeof(*tmp));
+
+		if (!tmp)
+			return -ENOMEM;
+		sal->lines = tmp;
+		sal->cap = new_cap;
+	}
+
+	dup = strdup(line);
+	if (!dup)
+		return -ENOMEM;
+
+	sal->lines[sal->nr++] = dup;
+	return 0;
+}
+
+static struct callchain_list *
+callchain_list__block_start(struct callchain_list *chain,
+			    struct callchain_node *cnode);
+
+static bool callchain_list__collect_block_asm(struct callchain_list *chain,
+					      struct callchain_node *cnode,
+					      struct stream_asm_lines *sal)
+{
+	struct callchain_list *start_chain;
+	struct thread *thread = chain->ms.thread;
+	struct machine *machine;
+	struct perf_insn x = { .cpu = -1 };
+	u8 buffer[MAXBB];
+	u64 start, end;
+	int len, off, ilen;
+	char insnbuf[256], linebuf[320];
+
+	if (!chain->branch_count ||
+	    (chain->brtype_stat && chain->brtype_stat->branch_to))
+		return true;
+
+	if (!thread || !thread__maps(thread)) {
+		stream_asm_lines__push(sal, "        <asm unavailable: no thread map>");
+		return false;
+	}
+
+	machine = maps__machine(thread__maps(thread));
+	if (!machine) {
+		stream_asm_lines__push(sal, "        <asm unavailable: no machine>");
+		return false;
+	}
+
+	start_chain = callchain_list__block_start(chain, cnode);
+	start = start_chain ? start_chain->ip : chain->ip;
+	end = chain->ip;
+
+	len = grab_bb(buffer, start, end, machine, thread,
+		      &x.is64bit, &x.cpumode, false);
+	if (len <= 0 && start != end) {
+		start = end;
+		len = grab_bb(buffer, start, end, machine, thread,
+			      &x.is64bit, &x.cpumode, false);
+	}
+	if (len <= 0) {
+		if (machine__kernel_ip(machine, end))
+			scnprintf(linebuf, sizeof(linebuf),
+				  "        <asm unavailable: cannot read kernel code at %016" PRIx64 " (missing vmlinux/kcore)>",
+				  end);
+		else
+			scnprintf(linebuf, sizeof(linebuf),
+				  "        <asm unavailable: cannot read code at %016" PRIx64 ">",
+				  end);
+		stream_asm_lines__push(sal, linebuf);
+		return false;
+	}
+
+	x.thread = thread;
+	x.machine = machine;
+
+	for (off = 0; off < len; off += ilen) {
+		u64 ip = start + off;
+
+		ilen = 0;
+		stream_dump_insn(&x, ip, buffer + off, len - off, &ilen,
+				 insnbuf, sizeof(insnbuf));
+		scnprintf(linebuf, sizeof(linebuf), "        %016" PRIx64 "  %s",
+			  ip, insnbuf);
+		if (stream_asm_lines__push(sal, linebuf) < 0)
+			break;
+		if (ip == end || ilen <= 0)
+			break;
+	}
+	return true;
+}
+
+static struct callchain_list *
+callchain_list__block_start(struct callchain_list *chain,
+			    struct callchain_node *cnode)
+{
+	struct callchain_list *pos;
+
+	/*
+	 * Skip non-branch entries inserted by inline expansion (branch_count == 0)
+	 * to locate the preceding branch target ('to') that starts this basic block.
+	 */
+	if (callchain_param.order == ORDER_CALLEE) {
+		pos = chain;
+		while (pos->list.next != &cnode->val) {
+			pos = list_next_entry(pos, list);
+			if (!pos->branch_count)
+				continue;
+			if (pos->brtype_stat && pos->brtype_stat->branch_to)
+				return pos;
+			return NULL;
+		}
+	} else {
+		bool skipped_own_to = false;
+
+		pos = chain;
+		while (pos->list.prev != &cnode->val) {
+			pos = list_prev_entry(pos, list);
+			if (!pos->branch_count)
+				continue;
+			if (!skipped_own_to) {
+				skipped_own_to = true;
+				continue;
+			}
+			if (pos->brtype_stat && pos->brtype_stat->branch_to)
+				return pos;
+			return NULL;
+		}
+	}
+
+	return NULL;
+}
+
+static unsigned int
+callchain_list__count_block_insns(struct callchain_list *start,
+				  struct callchain_list *end,
+				  struct evsel *evsel)
+{
+	struct symbol *sym = end->ms.sym;
+	struct map *map = end->ms.map;
+	struct annotation *notes;
+	struct disasm_line *dl;
+	u64 start_ip, end_ip;
+	unsigned int n_insn = 0;
+
+	if (!start || !sym || !map || start->ms.sym != sym ||
+	    !RC_CHK_EQUAL(start->ms.map, map) || symbol__inlined(sym))
+		return 0;
+
+	start_ip = map__dso_map_ip(map, start->ip);
+	end_ip = map__dso_map_ip(map, end->ip);
+	if (start_ip > end_ip || start_ip < sym->start || end_ip >= sym->end)
+		return 0;
+
+	if (symbol__annotate(&end->ms, evsel, NULL) < 0)
+		return 0;
+
+	notes = symbol__annotation(sym);
+	if (!notes || !notes->src)
+		return 0;
+
+	list_for_each_entry(dl, &notes->src->source, al.node) {
+		u64 ip;
+
+		if (dl->al.offset == -1)
+			continue;
+
+		ip = sym->start + dl->al.offset;
+		if (ip < start_ip)
+			continue;
+		if (ip > end_ip)
+			break;
+		n_insn++;
+	}
+
+	return n_insn;
+}
+
+static int callchain_list__branch_info_scnprintf(struct callchain_list *chain,
+						 struct callchain_node *cnode,
+						 struct evsel *evsel,
+						 const struct stream_report_opts *opts,
+						 u64 *running_cycles,
+						 char *bf, size_t bfsize)
+{
+	int printed = 0;
+
+	if (!chain->branch_count)
+		return 0;
+
+	if (chain->brtype_stat && chain->brtype_stat->branch_to) {
+		char tbuf[128] = "";
+		int tlen;
+
+		tlen = branch_type_str(chain->brtype_stat, tbuf, sizeof(tbuf));
+		if (tlen > 0)
+			printed += scnprintf(bf + printed, bfsize - printed,
+					     "%s)", tbuf);
+		if (chain->mispred_count || chain->predicted_count) {
+			double mispred_pct = chain->mispred_count * 100.0 /
+					     chain->branch_count;
+
+			printed += scnprintf(bf + printed, bfsize - printed,
+					     " [mispred: %.1f%% (%" PRIu64 "/%" PRIu64 ")]",
+					     mispred_pct,
+					     chain->mispred_count,
+					     chain->branch_count);
+		}
+		if (chain->abort_count) {
+			double abort_pct = chain->abort_count * 100.0 /
+					   chain->branch_count;
+
+			printed += scnprintf(bf + printed, bfsize - printed,
+					     " [abort: %.1f%%]", abort_pct);
+		}
+	} else if (chain->cycles_count) {
+		double avg_cycles = (double)chain->cycles_count /
+				    (double)chain->branch_count;
+		u64 cycles = chain->cycles_count / chain->branch_count;
+
+		if (cycles) {
+			struct callchain_list *block_start;
+			unsigned int n_insn = 0;
+
+			*running_cycles += cycles;
+			block_start = callchain_list__block_start(chain, cnode);
+			if (block_start)
+				n_insn = callchain_list__count_block_insns(block_start,
+									   chain, evsel);
+			if (n_insn) {
+				printed += scnprintf(bf + printed, bfsize - printed,
+						     " (%" PRIu64 " cycles [%" PRIu64 "] %.2f IPC)",
+						     cycles, *running_cycles,
+						     (double)n_insn / avg_cycles);
+			} else {
+				printed += scnprintf(bf + printed, bfsize - printed,
+						     " (%" PRIu64 " cycles [%" PRIu64 "])",
+						     cycles, *running_cycles);
+			}
+		}
+	}
+
+	if (opts->show_br_cntr && chain->br_cntr && chain->br_cntr_nr > 0 && evsel) {
+		char *cntr_str = NULL;
+		u64 denom = chain->from_count ?: chain->branch_count;
+
+		if (denom && !annotation_br_cntr_entry(&cntr_str, chain->br_cntr_nr,
+						       chain->br_cntr, denom, evsel) &&
+		    cntr_str) {
+			printed += scnprintf(bf + printed, bfsize - printed,
+					     " [br_cntr: %s]", cntr_str);
+			free(cntr_str);
+		}
+	}
+
+	return printed;
+}
+
+static char *format_stream_entry(struct callchain_list *chain,
+				 struct callchain_node *cnode,
+				 struct evsel *evsel,
+				 const struct stream_report_opts *opts,
+				 u64 *running_cycles,
+				 char *bf, size_t bfsize)
+{
+	char symbuf[256];
+	int printed;
+
+	callchain_list__sym_name(chain, symbuf, sizeof(symbuf), false);
+	printed = scnprintf(bf, bfsize, "%s", symbuf);
+	if (!chain->branch_count && !strstr(symbuf, "(inlined)"))
+		printed += scnprintf(bf + printed, bfsize - printed, " (inline)");
+	callchain_list__branch_info_scnprintf(chain, cnode, evsel, opts,
+					      running_cycles,
+					      bf + printed, bfsize - printed);
+
+	return bf;
+}
+
+static int stream_col_width(const struct stream_report_opts *opts)
+{
+	return opts->show_asm ? 72 : 65;
+}
+
 static void print_callchain_pair(struct stream *base_stream, int idx,
 				 struct evsel_streams *es_base,
-				 struct evsel_streams *es_pair)
+				 struct evsel_streams *es_pair,
+				 const struct stream_report_opts *opts)
 {
 	struct callchain_node *base_cnode = base_stream->cnode;
 	struct callchain_node *pair_cnode = base_stream->pair_cnode;
 	struct callchain_list *base_chain, *pair_chain;
-	char buf1[512], buf2[512], cbuf1[256], cbuf2[256];
+	char buf1[1024], buf2[1024], cbuf1[512], cbuf2[512];
 	char *s1, *s2;
 	double pct;
-
+	int width = stream_col_width(opts);
+	u64 base_running_cycles = 0, pair_running_cycles = 0;
+	bool dump_base_asm = opts->show_asm, dump_pair_asm = opts->show_asm;
 	printf("\nhot chain pair %d:\n", idx);
 
 	pct = (double)base_cnode->hit / (double)es_base->streams_hits;
@@ -238,11 +573,11 @@ static void print_callchain_pair(struct stream *base_stream, int idx,
 	scnprintf(buf2, sizeof(buf2), "cycles: %ld, hits: %.2f%%",
 		  callchain_avg_cycles(pair_cnode), pct * 100.0);
 
-	printf("%35s\t%35s\n", buf1, buf2);
+	printf("%*s\t%*s\n", width, buf1, width, buf2);
 
-	printf("%35s\t%35s\n",
-	       "---------------------------",
-	       "--------------------------");
+	printf("%*s\t%*s\n",
+	       width, "---------------------------",
+	       width, "--------------------------");
 
 	pair_chain = list_first_entry(&pair_cnode->val,
 				      struct callchain_list,
@@ -252,25 +587,49 @@ static void print_callchain_pair(struct stream *base_stream, int idx,
 		if (&pair_chain->list == &pair_cnode->val)
 			return;
 
-		s1 = callchain_list__sym_name(base_chain, cbuf1, sizeof(cbuf1),
-					      false);
-		s2 = callchain_list__sym_name(pair_chain, cbuf2, sizeof(cbuf2),
-					      false);
+		s1 = format_stream_entry(base_chain, base_cnode, es_base->evsel, opts,
+					 &base_running_cycles, cbuf1, sizeof(cbuf1));
+		s2 = format_stream_entry(pair_chain, pair_cnode, es_pair->evsel, opts,
+					 &pair_running_cycles, cbuf2, sizeof(cbuf2));
+
+		printf("%*s\t%*s\n", width, s1, width, s2);
+
+		if (dump_base_asm || dump_pair_asm) {
+			struct stream_asm_lines sal1 = {}, sal2 = {};
+			int max_nr;
+
+			if (dump_base_asm &&
+			    !callchain_list__collect_block_asm(base_chain, base_cnode, &sal1))
+				dump_base_asm = false;
+			if (dump_pair_asm &&
+			    !callchain_list__collect_block_asm(pair_chain, pair_cnode, &sal2))
+				dump_pair_asm = false;
+			max_nr = sal1.nr > sal2.nr ? sal1.nr : sal2.nr;
+			for (int i = 0; i < max_nr; i++) {
+				const char *a1 = i < sal1.nr ? sal1.lines[i] : "";
+				const char *a2 = i < sal2.nr ? sal2.lines[i] : "";
+
+				printf("%-*s\t%s\n", width, a1, a2);
+			}
+			stream_asm_lines__exit(&sal1);
+			stream_asm_lines__exit(&sal2);
+		}
 
-		scnprintf(buf1, sizeof(buf1), "%35s\t%35s", s1, s2);
-		printf("%s\n", buf1);
 		pair_chain = list_next_entry(pair_chain, list);
 	}
 }
 
 static void print_stream_callchain(struct stream *stream, int idx,
-				   struct evsel_streams *es, bool pair)
+				   struct evsel_streams *es, bool pair,
+				   const struct stream_report_opts *opts)
 {
 	struct callchain_node *cnode = stream->cnode;
 	struct callchain_list *chain;
-	char buf[512], cbuf[256], *s;
+	char buf[512], cbuf[512], *s;
 	double pct;
-
+	int width = stream_col_width(opts);
+	u64 running_cycles = 0;
+	bool dump_asm = opts->show_asm;
 	printf("\nhot chain %d:\n", idx);
 
 	pct = (double)cnode->hit / (double)es->streams_hits;
@@ -278,38 +637,68 @@ static void print_stream_callchain(struct stream *stream, int idx,
 		  callchain_avg_cycles(cnode), pct * 100.0);
 
 	if (pair) {
-		printf("%35s\t%35s\n", "", buf);
-		printf("%35s\t%35s\n",
-		       "", "--------------------------");
+		printf("%*s\t%*s\n", width, "", width, buf);
+		printf("%*s\t%*s\n",
+		       width, "", width, "--------------------------");
 	} else {
-		printf("%35s\n", buf);
-		printf("%35s\n", "--------------------------");
+		printf("%*s\n", width, buf);
+		printf("%*s\n", width, "--------------------------");
 	}
 
 	list_for_each_entry(chain, &cnode->val, list) {
-		s = callchain_list__sym_name(chain, cbuf, sizeof(cbuf), false);
+		s = format_stream_entry(chain, cnode, es->evsel, opts,
+					&running_cycles, cbuf, sizeof(cbuf));
 
 		if (pair)
-			scnprintf(buf, sizeof(buf), "%35s\t%35s", "", s);
+			printf("%*s\t%*s\n", width, "", width, s);
 		else
-			scnprintf(buf, sizeof(buf), "%35s", s);
+			printf("%*s\n", width, s);
+
+		if (dump_asm) {
+			struct stream_asm_lines sal = {};
+
+			if (!callchain_list__collect_block_asm(chain, cnode, &sal))
+				dump_asm = false;
+			for (int i = 0; i < sal.nr; i++) {
+				if (pair)
+					printf("%*s\t%s\n", width, "", sal.lines[i]);
+				else
+					printf("%s\n", sal.lines[i]);
+			}
+			stream_asm_lines__exit(&sal);
+		}
+	}
+}
+
+static void print_br_cntr_legend(struct evsel *evsel)
+{
+	char *abbr_list = NULL;
+
+	if (!evsel)
+		return;
 
-		printf("%s\n", buf);
+	if (!annotation_br_cntr_abbr_list(&abbr_list, evsel, true) && abbr_list) {
+		printf("%s\n", abbr_list);
+		free(abbr_list);
 	}
 }
 
 static void callchain_streams_report(struct evsel_streams *es_base,
-				     struct evsel_streams *es_pair)
+				     struct evsel_streams *es_pair,
+				     const struct stream_report_opts *opts)
 {
 	struct stream *base_stream;
 	int i, idx = 0;
 
+	if (opts->show_br_cntr)
+		print_br_cntr_legend(es_base->evsel);
+
 	printf("[ Matched hot streams ]\n");
 	for (i = 0; i < es_base->nr_streams; i++) {
 		base_stream = &es_base->streams[i];
 		if (base_stream->pair_cnode) {
 			print_callchain_pair(base_stream, ++idx,
-					     es_base, es_pair);
+					     es_base, es_pair, opts);
 		}
 	}
 
@@ -319,7 +708,7 @@ static void callchain_streams_report(struct evsel_streams *es_base,
 		base_stream = &es_base->streams[i];
 		if (!base_stream->pair_cnode) {
 			print_stream_callchain(base_stream, ++idx,
-					       es_base, false);
+					       es_base, false, opts);
 		}
 	}
 
@@ -329,13 +718,16 @@ static void callchain_streams_report(struct evsel_streams *es_base,
 		base_stream = &es_pair->streams[i];
 		if (!base_stream->pair_cnode) {
 			print_stream_callchain(base_stream, ++idx,
-					       es_pair, true);
+					       es_pair, true, opts);
 		}
 	}
 }
 
 void evsel_streams__report(struct evsel_streams *es_base,
-			   struct evsel_streams *es_pair)
+			   struct evsel_streams *es_pair,
+			   const struct stream_report_opts *opts)
 {
-	return callchain_streams_report(es_base, es_pair);
+	static const struct stream_report_opts default_opts = {};
+
+	callchain_streams_report(es_base, es_pair, opts ?: &default_opts);
 }
diff --git a/tools/perf/util/stream.h b/tools/perf/util/stream.h
index 50f7e6e04982..c5187c97d68b 100644
--- a/tools/perf/util/stream.h
+++ b/tools/perf/util/stream.h
@@ -13,12 +13,16 @@ struct stream {
 
 struct evsel_streams {
 	struct stream		*streams;
-	const struct evsel	*evsel;
+	struct evsel		*evsel;
 	int			nr_streams_max;
 	int			nr_streams;
 	u64			streams_hits;
 };
 
+struct stream_report_opts {
+	bool			show_asm;
+	bool			show_br_cntr;
+};
 struct evlist_streams {
 	struct evsel_streams	*ev_streams;
 	int			nr_evsel;
@@ -36,6 +40,7 @@ void evsel_streams__match(struct evsel_streams *es_base,
 			  struct evsel_streams *es_pair);
 
 void evsel_streams__report(struct evsel_streams *es_base,
-			   struct evsel_streams *es_pair);
+			   struct evsel_streams *es_pair,
+			   const struct stream_report_opts *opts);
 
 #endif /* __PERF_STREAM_H */
-- 
2.56.0

