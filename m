Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292411;
	b=WLQM/LaL2mtpMprnazo0n2x9hU1q54GYJxUAjZONZS2xby7Q9YGb8h1tVyTDX2edt5Ip
	 r01hpWmayZFVsR0cGlSZ4wtqvzip0upPQ11JX8+fz0+jrhgu3PBOOb71eD3WsYkHx36IK
	 KpH75beRPpqOwvtQY73BEwNQ/eIc8p7jYeJsPTrOo0lZ4/socgM4MSyISz665vlnrIm+N
	 XtS7juUjswIxL9wtH67ulx9sLa2pt/GpIzrp8wHDaz4ccfa2VPVmSmhqRHo+O5Cfk8eLS
	 1fARL/VeS/KQPs4rhDmOtNEbs6wWULXmsZe6K9JZUa+71W+E9V34bEcuYCs4CVfFLrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+F5W8PeR5x54d80msxj/+dgVf4z1ZFGRKRnVbcBvACo=;
	b=A2vcXKTkhMPxHTpkDA5zil4b/eP0AeLwsgzZZj806JSxUU6ulhFpN15TdZuNDcfSG4XO
	 6M2juUSinvUfy5Hk+edj4DyHnI42xHuVGIaKVg7r6xk+aJ5+Yub/kTTs5LK57354XEPWY
	 5+7iFyNHceOAlNdaG0TarTMbx4FT4guHZHPJ15o0gNTPIvTBd+AmtDqtkoCgqs6aw4NIN
	 TK7Hfr5h6PFYpRMgSmBWps1Liriwlrhb1vZl/9Ay4Oc/dUxXnSJe4KZ+y3Gsx9FM4D6iw
	 9T88oCunUL4Px6zi7vKCv27Knk6BdZQu77loidefkylN4lLeD7E4y/OYGEbmbNVoAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHp7oujI;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155AC606A336
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHp7oujI
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so189662eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292410; x=1797897210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+F5W8PeR5x54d80msxj/+dgVf4z1ZFGRKRnVbcBvACo=;
        b=WHp7oujIxwlqjwnMdAH5Wv1mDidy+Oh+ePKgK+GKlWuz6FF6hZf8txxecshjdYH80G
         Drl9TZXlpKurlsu20doPv4zBSpQKaQbJL98DGsc8Ypd0lRQu1Bwq3Y+FgfMsso/iw9lg
         BF2vlZlKB1B0byh3XJ4bs8JU2wpjzq3PIzCTwmqqrLKFJAjVgSiRWt5P2QN7HT2Ial9L
         YUhVCo4VEZx01Y67Vs/MvHmcEiYgG7VOhS7zDTVfgWzSx1Am6pF1FShXDv+Q6D5VMJFd
         amnAOuwQIQlV2f0Mi7vrckvuP/rOA5+ncAbSXSMitFCnbu40NmJGeCWB8ORzPp7hNaFB
         k7gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292410; x=1797897210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+F5W8PeR5x54d80msxj/+dgVf4z1ZFGRKRnVbcBvACo=;
        b=qhoQHdfKC/dD1VHMQ8WB5xzLyjLpCHur2jPzOt8NyEju9xcSsFd2Oyvyf52079wNqT
         WSzWIUg4zvclDKAqKYQjmPSWAuvqK7JUMu3YUKszs3ZPl7bDOytGdMyPhhR4B7ALeRVz
         6meHYiSBR/eqMtrdoJyUzipSHHdkV/UIE2AIFZPuCOjKh4edOmjbdsftEoK1L8BBcD2U
         Yrd9e7Oe2nFaPs1+1T3fEeVB02bHeW/zCgHH0+w50Nc7nOPwEyCWLAiEQR6+FjaagmpY
         exNBOeiT0y4wPV42qMB3Z+jGbH6BqzgsPF171WWwfrTx+87ZKpacDRLGRhQPUAMQCf5j
         VU/Q==
X-Forwarded-Encrypted: i=1; AL+hErEi/+9nBI6fiG+St3L8j2AiqdyDloQHWcEjHQIhGW71XF2rNtAxcFa6dTi3NTQKUdQYbfoYRSoEpjckz22IB9wj@vger.kernel.org
X-Gm-Message-State: AB4q+uHLlt6KU9JtKMgKyhadRWcp1nNXDS9QcZgiz2QqBvs4lS4msGDb
	IfBW7fe0DcQOH5dGsSAiTkWR7zZO26LuF+Efhoz7MJXGbP/QbmpD4IV8iepLOJP4uITPwTGn55d
	OWD1OZg1i5g==
X-Received: from dybnb29.prod.google.com ([2002:a05:7300:cc9d:b0:386:9a0b:1f64])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6ca6:b0:386:b08e:4b7b
 with SMTP id 5a478bee46e88-389fc96e361mr10127133eec.29.1797292409822; Mon, 14
 Dec 2026 15:53:29 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:01 -0800
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235301.2946772-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235301.2946772-10-irogers@google.com>
Subject: [PATCH v2 9/9] perf test: Expand stat_bpf_counters_cgrp.sh for
 multiplexed and >128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add two checks to tools/perf/tests/shell/stat_bpf_counters_cgrp.sh:
- check_multiplexed_events: when hardware cycles are supported, verify
  16 multiplexed cycles events under --bpf-counters --for-each-cgroup /
  are all counted and scaled without <not counted>.
- check_many_events: on Linux 6.4+ with readable vmlinux BTF, verify
  150 cpu-clock events (> legacy 128 limit) stay on BPF counters and
  produce 150 counted lines.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../tests/shell/stat_bpf_counters_cgrp.sh     | 94 +++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
index d1b4632c17a3..d652a32c7c41 100755
--- a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
+++ b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
@@ -72,10 +72,104 @@ check_evlist_expand()
 	fi
 }
 
+# Verify multiplexed hardware counters are properly scaled (not <not counted>).
+check_multiplexed_events()
+{
+	if ! multiplex_probe=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e cycles -x, true 2>&1); then
+		return 0
+	fi
+	if echo "${multiplex_probe}" | grep -q -F "<not "; then
+		return
+	fi
+
+	# Request 16 hardware events on root cgroup to force PMC multiplexing.
+	# 200ms spans ~50 multiplexing ticks so every event is scheduled.
+	multiplex_events=$(printf 'cycles,%.0s' {1..15})cycles
+	if ! multiplex_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${multiplex_events}" -x, sleep 0.2 2>&1); then
+		echo "Failed to run multiplexed events test"
+		if [ "${verbose}" = "1" ]; then
+			echo "${multiplex_output}"
+		fi
+		exit 1
+	fi
+	if echo "${multiplex_output}" | grep -q -F "<not "; then
+		echo "Some multiplexed events were not counted"
+		if [ "${verbose}" = "1" ]; then
+			echo "${multiplex_output}"
+		fi
+		exit 1
+	fi
+}
+
+# Verify >128 events stay on BPF counters when bpf_iter_num is supported.
+check_many_events()
+{
+	if [ ! -r /sys/kernel/btf/vmlinux ]; then
+		return 0
+	fi
+	if [ ! -r /proc/sys/net/core/bpf_jit_enable ] || \
+	   [ "$(cat /proc/sys/net/core/bpf_jit_enable)" = "0" ]; then
+		return 0
+	fi
+	IFS='.-' read -r kmaj kmin _ <<< "$(uname -r)"
+	kmaj=${kmaj%%[!0-9]*}
+	kmin=${kmin%%[!0-9]*}
+	if [ -z "${kmaj}" ] || [ -z "${kmin}" ] || [ "${kmaj}" -lt 6 ] || \
+	   { [ "${kmaj}" -eq 6 ] && [ "${kmin}" -lt 4 ]; }; then
+		return 0
+	fi
+
+	# Skip when perf was built against libbpf < 1.2 or the kernel/arch JIT
+	# rejects kfunc calls (-ENOTSUPP / -EOPNOTSUPP).
+	many_probe=$(perf stat -v -a --bpf-counters --for-each-cgroup / \
+		-e cpu-clock true 2>&1 || true)
+	if echo "${many_probe}" | grep -q -F \
+		-e "built without bpf_iter_num support" \
+		-e "kernel does not support bpf_iter_num kfuncs"; then
+		return 0
+	fi
+
+	many_events=$(printf 'cpu-clock,%.0s' {1..149})cpu-clock
+	if ! many_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${many_events}" -x, true 2>&1); then
+		echo "Failed to run 150-event cgroup test"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+	if echo "${many_output}" | grep -q -F "Disabling BPF counters"; then
+		echo "BPF counters were disabled for 150-event cgroup run"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+	if echo "${many_output}" | grep -q -F "<not "; then
+		echo "Some events in 150-event cgroup run were not counted"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+	many_lines=$(echo "${many_output}" | grep -c "cpu-clock" || true)
+	if [ "${many_lines}" != "150" ]; then
+		echo "Expected 150 cpu-clock lines, got ${many_lines}"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+}
+
 check_bpf_counter
 find_cgroups
 
 check_system_wide_counted
 check_evlist_expand
+check_multiplexed_events
+check_many_events
 
 exit 0
-- 
2.56.1.987.g2ec0ab4260-goog

