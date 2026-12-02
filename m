Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213735;
	b=nkDk34PHIAsY0cKobmQM3u21qfGlqgMup7LmRoBfublUCllh0eb8+GIm7M3xHI0vOp+e
	 Gw/vLbTSBrYw7jLA/85NRpraBgSWLnWjSxkykOxJ4OnZTSIUCV0ps3mui3pBmKpbcCaNb
	 7Toljxygc2gbE1OYDWOX4tLPTJyFHE2w3HnTpcBLgi7tSD0CCzLq9vxb3LKs+WO8qF+yd
	 a6iGeyH8b6EhtukQgJLIeXEL6EhnHFouwrsDCDAewOw7CxZqN919Y0uyhfSBzcLRqWqyb
	 BxCl0UP1N6S7wWeSg9IAqD+FDm/PZQjZ3xvLFtgyLD6eYNrONcSYOcPbZAeCmpva3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AfT2Sj50EXihbYp+aY5ziYrds1tr9L5Q3n96AvEwX6o=;
	b=f6tiIVpg7TMt6NNHhjctxHAeMyCNjwCW8UawryYRIQX/NyrWRSAzQeUEacrtWVVPY+oW
	 rsJOyDOvZ1V/DDUwck0fbcFvJdAJu5lcynnVq9x0uawqbyMEormSM2RnYJHshI5w6RMmf
	 XmbmGkLpIcZzkVLM0yYlt9xDQb3hSPxZJ7pGtqD7FpuJCsh4/JihVHPvGhHBKs8B5/6AN
	 Xeg1RivjcXrbNcosDPR16SyB9aNlIvLxT9YQ8wztfePyiYvggpuZnKlaFW2uF0PxdrG/A
	 LXg4+1cz8o4TIOGeS4lyEAGnjletsjPMzy2MFjV19CYz4JLo/UCvHi30inZSn88eKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBW0bHTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3AC606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBW0bHTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4661F0089A;
	Wed,  2 Dec 2026 12:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213735;
	bh=AfT2Sj50EXihbYp+aY5ziYrds1tr9L5Q3n96AvEwX6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBW0bHTvC7wjkO++ExCyuA/IXMaSljmf2fdY5oaR9xUg5BjhfadRQZeKi8SDmKf8A
	 p3cL2qvZ37B0x+XyBtHVqUrePWCSqW5H9j+557V2qDwORp1Ay8ecn8fy3Nv/ehsV6R
	 Z+4FP+Q7Gs5FhTi3X9r1tBF0sZl85/8wyPhCGcLaX2mqD8l9WnusXzXOzFl+jfRdrX
	 XuknVKDfpA3F9EGF8D3SxQvIaIt9WwljJrauUfbFbgYI6C2pGUYhyu+FSta45BfNg3
	 YFrV1YhCwLyMI/PDwqrck2SgNdXTNZmEaD8gYVOZ/l5e/6hRS+MfEINBC6jr9rdBKO
	 X9lYWa9NK9qIA==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v3 12/18] perf tests trace: Exercise the tracing options
Date: Wed,  2 Dec 2026 09:14:28 -0300
Message-ID: <20261202121434.2224-13-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202121434.2224-1-acme@kernel.org>
References: <20261202121434.2224-1-acme@kernel.org>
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

Cover page faults, scheduler stats, syscall and failure summaries,
event limits, callchains, target filters and the remaining tracing
options.  Like the summary test it needs root.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/trace_options.sh | 103 ++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100755 tools/perf/tests/shell/trace_options.sh

diff --git a/tools/perf/tests/shell/trace_options.sh b/tools/perf/tests/shell/trace_options.sh
new file mode 100755
index 0000000000000000..5935f9ced6effa03
--- /dev/null
+++ b/tools/perf/tests/shell/trace_options.sh
@@ -0,0 +1,103 @@
+#!/bin/bash
+# perf trace option tests
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+
+. "$(dirname $0)"/lib/probe.sh
+
+skip_if_no_perf_trace || exit 2
+
+# The syscall tracepoints need root to open.
+if [ "$(id -u)" != 0 ]; then
+	echo "[Skip] No root permission"
+	exit 2
+fi
+
+err=0
+out=$(mktemp /tmp/__perf_test_trace_opts.out.XXXXX)
+
+cleanup() {
+	rm -f "${out}"
+
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	echo "Unexpected signal in ${FUNCNAME[1]}"
+	cleanup
+	exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+run_trace() {
+	local desc="$1" expect="$2"
+
+	shift 2
+	echo "Trace ${desc}"
+	if ! perf trace "$@" > "${out}" 2>&1; then
+		echo "Trace ${desc} [Failed: perf trace failed]"
+		cat "${out}"
+		err=1
+		return
+	fi
+	if [ -n "${expect}" ] && ! grep -qE "${expect}" "${out}"; then
+		echo "Trace ${desc} [Failed: missing '${expect}']"
+		cat "${out}"
+		err=1
+		return
+	fi
+	echo "Trace ${desc} [Success]"
+}
+
+# Page faults are software events, not syscalls, and exercise the
+# separate page fault printing path.
+run_trace "pagefaults" "fault \[" -F all -- perf test -w noploop 1
+run_trace "minor pagefaults" "fault \[" -F min -- perf test -w noploop 1
+run_trace "major pagefaults" "" -F maj -- sleep 0.1
+
+# sched_stat_runtime feeds the "sched" summary counters.
+run_trace "sched" "" --sched -s -- sleep 0.1
+
+run_trace "syscalls" "" --syscalls -- true
+# -e is a callback that replaces ev_qualifier, so the syscall list must
+# be a single comma-separated argument rather than three -e flags.
+run_trace "events" "openat" -e openat,read,write -- cat /dev/null
+run_trace "failure" "" --failure -- false
+run_trace "errno summary" "" --errno-summary -s -- cat /dev/null
+run_trace "summary" "" -S --summary-mode=total -- cat /dev/null
+run_trace "summary thread" "" -s --summary-mode=thread -- cat /dev/null
+run_trace "duration filter" "" --duration 0.01 -- cat /dev/null
+run_trace "max events" "" --max-events 5 -e write -- seq 1 100
+run_trace "sort events" "" --sort-events -e write -- echo hello
+run_trace "call graph" "" --call-graph fp --max-stack 5 --min-stack 1 \
+	-e write -- echo hello
+run_trace "kernel syscall graph" "" --kernel-syscall-graph \
+	--call-graph fp -e write -- echo hello
+run_trace "libtraceevent print" "" --libtraceevent_print \
+	-e kmem:kmalloc -- true
+run_trace "filter pids" "" --filter-pids 1 -- cat /dev/null
+run_trace "proc map timeout" "" --proc-map-timeout 100 -- cat /dev/null
+run_trace "mmap pages" "" -m 8 -- sleep 0.1
+run_trace "delay" "" -D 10 -- sleep 0.1
+run_trace "no inherit" "" --no-inherit -- sleep 0.1
+if perf check feature -q bpf_skeletons; then
+	run_trace "uid" "" -u "$(id -un)" -- true
+else
+	echo "Trace uid [Skipped: no BPF skeleton support]"
+fi
+run_trace "cpu" "" -C 0 -- sleep 0.1
+run_trace "pid" "" -p $$ -- sleep 0.1
+run_trace "tid" "" -t $$ -- sleep 0.1
+run_trace "verbose" "" -v -e write -- echo hello
+run_trace "bitmask list" "" --bitmask-list -e openat -- cat /dev/null
+run_trace "print sample" "" --print-sample -e write -- echo hello
+
+echo "Trace invalid pagefault type"
+if perf trace -F bogus -- true > "${out}" 2>&1; then
+	echo "Trace invalid pagefault type [Failed: accepted invalid value]"
+	err=1
+fi
+
+cleanup
+exit $err
-- 
2.56.0

