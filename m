Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964904;
	b=tMCc2/FMTANDUnRPYX6R2Zhp+mRY5efqi/uNBM3dvUxb/cwVxhKWbRvmzJVlhxAsw5dt
	 66CAEgbOZVyPFexMaJlWPcrG5X+sSkplVZc4U8j3J+gVHfC9LnEcxsumgKnOFWB2tR+nt
	 dDB/PSHFDF2NDFF4fbN4P/cXT1HjdeR6hKbAUOeRxfMk/caO1YQTPZ5E3q6QU8vn6uk6d
	 o7Yl9hJzJAR32Bp0oi9MBCKAO0k/YklPSarq5gXBp9fO0k4Q2mzaei6Lcw0wGvLwmfK8O
	 3keNZBfWxNLs3GbBjE8Ho/npv9NuufhunhDwJy9cmojglyex0qqyxthqRtaCITzdhZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964904;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B6EtcMezPPmzifW8j5cNcTsKEzJNbR6BoKet2GD//Hk=;
	b=1MtEucaWJI5prcCFfs/4zKKupe64oSxVXThO284nsB5Yg5/F5udajnKOFjBoRK6dyzwM
	 bhGZQ/XEv+/atcFbI5TzI9EuT8iTO2IsPOab9xKbzk/iXwVJWckYDTiraEvakcecr5xn+
	 67/DecTTzWQZ+sgTZq9wrg1vhewsNG71LNCM+9PKVlZz+fkwFyW7SCBF5YWbUcfNUqEle
	 DvF3dU0LiDJYPR/mIcFmQvXCOugHgkc3ob6n3S8DIcdwTfmMsxaKop+qfUKdbDWqHXEm7
	 LoAIoyZDUxkkA3xjU3apPqvBFsNGY98nrmq1WovvYxub34KXy7fRQAqUlH/s8othruQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1yPKVRi;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED8D606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 04:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1yPKVRi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796964903; x=1828500903;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=B6EtcMezPPmzifW8j5cNcTsKEzJNbR6BoKet2GD//Hk=;
  b=Y1yPKVRiWx93JWNWDSkVia/btSIrj7FxJjc+s2towg+TRmsEi1G2eOKB
   HO38Y8R5chbbma7QJB5bV3o10IYcP1sqeYFGGVOq1uz2TBP7XcTWoLsfv
   BWGTjjmkFW++xS6ZIleGAdGudCyLnbSHrfeu8mEKR+jgs8yvGOCjfgPW9
   BKlQQgmaRNgSLkFh8ZxEpwTiBfZtcmQGtTAnYtmgL0uGpkWOep62KZICQ
   /yjnv4cgkzENWj8svMKIkrkMLj5PueLmXqXUkU41OhXhCutwX11d+kp1s
   +hp5cclB43p1S/VLWQfbRWcy5Rw1PUEvZ2lwkt0nt3uBNLPewwXL+AtNx
   Q==;
X-CSE-ConnectionGUID: 4as6esJyQ+KPBeK5932NOw==
X-CSE-MsgGUID: 9QXTtWzKQtCwyjwkYfNz0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5989939"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5989939"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 20:55:02 -0800
X-CSE-ConnectionGUID: XZXNQwarRS620zEwdnqTqQ==
X-CSE-MsgGUID: gUVg0Wf0TKGq8KYyT2OM/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15650949"
Received: from tassilo.jf.intel.com ([10.54.38.190])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 20:55:03 -0800
From: Andi Kleen <ak@linux.intel.com>
To: acme@kernel.org
Cc: namhyung@kernel.org,
	linux-perf-users@vger.kernel.org,
	Andi Kleen <ak@kernel.org>
Subject: [PATCH v1] perf record: Don't request a callchain for user-only LBR call graphs
Date: Thu, 10 Dec 2026 20:54:49 -0800
Message-ID: <20261211045449.2690082-1-ak@linux.intel.com>
X-Mailer: git-send-email 2.56.0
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

perf record --call-graph lbr sets both PERF_SAMPLE_CALLCHAIN and an LBR
call-stack PERF_SAMPLE_BRANCH_STACK. For a user-only event the recorded
callchain is unused: resolve_lbr_callchain_sample() takes only the
kernel part up to PERF_CONTEXT_USER and builds the user stack from the
sample IP and the LBR, discarding the frame-pointer user stack the kernel
walked at PMI time.

The callchain is also expensive. PERF_SAMPLE_CALLCHAIN is not in the
large PEBS sample flags, so the kernel disables large PEBS and takes a
PMI for every PEBS record, while PERF_SAMPLE_BRANCH_STACK alone can stay
in large PEBS when the PEBS record contains the LBR (Architectural PEBS
with ARCH_PEBS_LBR).

For a user-only (exclude_kernel) event, request only the branch stack.
When reading, give such samples a one-entry PERF_CONTEXT_USER callchain
and mark the evsel as having a callchain (synth_sample_type), so that
perf report and perf script reconstruct the stack from the LBR as
before. Events that include the kernel still record the callchain, as
the kernel part must be captured at PMI time.

On Panther Lake (Architectural PEBS), instructions:upp with
--call-graph lbr at ~1,000 samples/s:

                   PMIs/sample   cost per sample (core cycles, median)
                   before after  before  after   change
  P-core           1.00   0.016   1.00x  0.27x   -72.6%
  E-core           1.00   0.012   1.00x  0.27x   -73.3%

The per-sample cost now matches -j any,u (within 2%).
Reconstructed call stacks of a recursive test workload are identical.
Data recorded this way shows no callchains with older perf versions.

Add a user-only case to the LBR shell test.

Signed-off-by: Andi Kleen <ak@kernel.org>
---
 tools/perf/builtin-report.c          |  4 +++
 tools/perf/tests/shell/record_lbr.sh | 42 +++++++++++++++++++++++++++
 tools/perf/util/evsel.c              | 43 ++++++++++++++++++++++++++++
 tools/perf/util/evsel.h              | 19 ++++++++++++
 tools/perf/util/intel-pt.c           |  4 ++-
 5 files changed, 111 insertions(+), 1 deletion(-)

diff --git a/tools/perf/builtin-report.c b/tools/perf/builtin-report.c
index 8ca54463a84b..b907514ab056 100644
--- a/tools/perf/builtin-report.c
+++ b/tools/perf/builtin-report.c
@@ -380,6 +380,10 @@ static int report__setup_sample_type(struct report *rep)
 	     !session->itrace_synth_opts->set))
 		sample_type |= PERF_SAMPLE_CALLCHAIN;
 
+	/* e.g. a user-only LBR call stack recorded without a callchain */
+	evlist__for_each_entry(session->evlist, evsel)
+		sample_type |= evsel->synth_sample_type & PERF_SAMPLE_CALLCHAIN;
+
 	if (session->itrace_synth_opts->last_branch ||
 	    session->itrace_synth_opts->add_last_branch)
 		sample_type |= PERF_SAMPLE_BRANCH_STACK;
diff --git a/tools/perf/tests/shell/record_lbr.sh b/tools/perf/tests/shell/record_lbr.sh
index 58a332af67b3..24976a4b1fce 100755
--- a/tools/perf/tests/shell/record_lbr.sh
+++ b/tools/perf/tests/shell/record_lbr.sh
@@ -69,6 +69,47 @@ lbr_callgraph_test() {
   echo "$test [Success]"
 }
 
+# A user-only event records only the LBR call stack (no kernel callchain);
+# the callchain must still be reconstructed: test_loop is called from thfunc.
+check_lbr_user_callgraph() {
+  # Verify PERF_SAMPLE_CALLCHAIN (0x20) is not set in the recorded sample_type
+  if perf evlist -v -i "${perfdata}" 2>&1 | grep -q 'CALLCHAIN'
+  then
+    return 1
+  fi
+  perf report --stdio -i "${perfdata}" > "${perfdata}".txt 2>&1 || return 1
+  grep -q -w thfunc "${perfdata}".txt || return 1
+  perf script -i "${perfdata}" -F ip,sym > "${perfdata}".txt 2>&1 || return 1
+  grep -A1 -w test_loop "${perfdata}".txt | grep -q -w thfunc
+}
+
+lbr_user_callgraph_test() {
+  test="LBR user-only callgraph"
+
+  echo "$test"
+  set +e
+  perf_record_with_retry "${perfdata}" "check_lbr_user_callgraph" "perf test -w thloop" \
+    -e cycles:u --call-graph lbr
+  local ret=$?
+  set -e
+
+  if [ $ret -eq 2 ]; then
+    echo "$test [Failed support missing]"
+    if [ $err -eq 0 ]
+    then
+      err=2
+    fi
+    return
+  elif [ $ret -eq 1 ]; then
+    head -40 "${perfdata}".txt
+    echo "$test [Failed missing callchain]"
+    err=1
+    return
+  fi
+
+  echo "$test [Success]"
+}
+
 check_lbr_samples() {
   local out
   out=$(perf report -D -i "${perfdata}" 2> /dev/null | grep -A1 'PERF_RECORD_SAMPLE')
@@ -137,6 +178,7 @@ parallel_lbr_test() {
 }
 
 lbr_callgraph_test
+lbr_user_callgraph_test
 
 # Sequential
 lbr_test "-b" "any branch" 2
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index 72f34098e1e5..50242ed7f363 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -467,6 +467,8 @@ static void evsel__init(struct evsel *evsel,
 	perf_evsel__object.init(evsel);
 	evsel->sample_size = __evsel__sample_size(attr->sample_type);
 	evsel__calc_id_pos(evsel);
+	if (evsel__lbr_callstack_without_callchain(evsel))
+		evsel->synth_sample_type |= PERF_SAMPLE_CALLCHAIN;
 	evsel->cmdline_group_boundary = false;
 	evsel->per_pkg_mask  = NULL;
 	evsel->collect_stat  = false;
@@ -1120,6 +1122,19 @@ static void __evsel__config_callchain(struct evsel *evsel, const struct record_o
 							PERF_SAMPLE_BRANCH_NO_CYCLES |
 							PERF_SAMPLE_BRANCH_NO_FLAGS |
 							PERF_SAMPLE_BRANCH_HW_INDEX;
+				/*
+				 * For a user-only event the callchain is built from
+				 * the sample IP and the LBR call stack (see
+				 * resolve_lbr_callchain_sample()); a kernel callchain
+				 * would only add the frame-pointer user stack that is
+				 * discarded, and it prevents large PEBS, forcing a PMI
+				 * per sample. Request only the branch stack unless
+				 * user callchains are excluded.
+				 */
+				if (attr->exclude_kernel && !attr->exclude_callchain_user) {
+					evsel__reset_sample_bit(evsel, CALLCHAIN);
+					evsel->synth_sample_type |= PERF_SAMPLE_CALLCHAIN;
+				}
 			}
 		} else
 			 pr_warning("Cannot use LBR callstack with branch stack. "
@@ -1815,11 +1830,23 @@ void evsel__config(struct evsel *evsel, const struct record_opts *opts,
 	if (opts->all_user) {
 		attr->exclude_kernel = 1;
 		attr->exclude_user   = 0;
+		if ((attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
+		    (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
+		    !attr->exclude_callchain_user) {
+			evsel__reset_sample_bit(evsel, CALLCHAIN);
+			evsel->synth_sample_type |= PERF_SAMPLE_CALLCHAIN;
+		}
 	}
 
 	if (opts->all_kernel) {
 		attr->exclude_kernel = 0;
 		attr->exclude_user   = 1;
+		if ((attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
+		    (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
+		    (evsel->synth_sample_type & PERF_SAMPLE_CALLCHAIN)) {
+			evsel__set_sample_bit(evsel, CALLCHAIN);
+			evsel->synth_sample_type &= ~PERF_SAMPLE_CALLCHAIN;
+		}
 	}
 
 	if (evsel->core.pmu_cpus || evsel->unit)
@@ -3722,6 +3749,22 @@ int __evsel__parse_sample(struct evsel *evsel, union perf_event *event,
 			OVERFLOW_CHECK(array, sz, max_size);
 			array = (void *)array + sz;
 		}
+
+		/*
+		 * A user-only LBR call stack recorded without a callchain: give
+		 * the sample a user-context callchain so that
+		 * resolve_lbr_callchain_sample() builds the stack from the IP
+		 * and the LBR entries, as when a callchain was recorded.
+		 */
+		if (evsel__lbr_callstack_without_callchain(evsel) &&
+		    data->branch_stack->nr > 0) {
+			static struct {
+				u64 nr;
+				u64 ips[1];
+			} user_callchain = { .nr = 1, .ips = { PERF_CONTEXT_USER } };
+
+			data->callchain = (struct ip_callchain *)&user_callchain;
+		}
 	}
 
 	if (type & PERF_SAMPLE_REGS_USER) {
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..58f5e193073b 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -559,6 +559,25 @@ static inline bool evsel__has_branch_callstack(const struct evsel *evsel)
 	return evsel->core.attr.branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK;
 }
 
+/*
+ * perf record --call-graph lbr on a user-only event records the LBR call
+ * stack without PERF_SAMPLE_CALLCHAIN, so that large PEBS stays enabled; the
+ * callchain is synthesized from the sample IP and the LBR when parsing.
+ */
+static inline bool evsel__lbr_callstack_without_callchain(const struct evsel *evsel)
+{
+	const struct perf_event_attr *attr = &evsel->core.attr;
+
+	return (attr->sample_type & PERF_SAMPLE_BRANCH_STACK) &&
+	       !(attr->sample_type & PERF_SAMPLE_CALLCHAIN) &&
+	       (attr->branch_sample_type & PERF_SAMPLE_BRANCH_CALL_STACK) &&
+	       (attr->branch_sample_type & PERF_SAMPLE_BRANCH_USER) &&
+	       !(attr->branch_sample_type & (PERF_SAMPLE_BRANCH_KERNEL |
+					     PERF_SAMPLE_BRANCH_HV)) &&
+	       attr->exclude_kernel &&
+	       !attr->exclude_callchain_user;
+}
+
 static inline bool evsel__has_branch_hw_idx(const struct evsel *evsel)
 {
 	return evsel->core.attr.branch_sample_type & PERF_SAMPLE_BRANCH_HW_INDEX;
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 9b7d315ca391..67d40c9edf73 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -2587,7 +2587,9 @@ static int intel_pt_do_synth_pebs_sample(struct intel_pt_queue *ptq, struct evse
 	}
 
 	ret = intel_pt_deliver_synth_event(pt, event, &sample,
-					   sample_type | evsel->synth_sample_type);
+					   sample_type |
+					   (sample.callchain ? evsel->synth_sample_type :
+					    (evsel->synth_sample_type & ~PERF_SAMPLE_CALLCHAIN)));
 	perf_sample__exit(&sample);
 	return ret;
 }
-- 
2.56.0

