Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407648;
	b=uXXFGIEQlbv3e3jGsk1BARYmYYKJ8EI6QWgurGgMj3vuZCIRl/dIB3RibKspidKnNsek
	 0Q8w0RJNZ240JoBZp0hF4qbG4DKJ+l61Ee+yFR2xICF8y/bvemi4t4nyCeq+naxKO+rBP
	 Gq4nZO0/5+5dX+cpDbFNtEJACHlNf4Q3+wWqgGY2beig080RJPQAgewFncUBdVXfMEp7d
	 fsenclPgGcF06wCpZ1Ll2/vWAAMYnvRo/zfgjyCWFGh2YqnqJ54SH741CGwFnEFzAkN25
	 gWRGwuN8FxX8iKvqE3G7vOcZpjHBaif9ALoyV480nk734uIOmt1eTvvECUW3SWffYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3b0UI63L+DsWvvY5HmGcSoAtGbv8NYR74lV/7lJjYEY=;
	b=Snbqdf0T8LtMcNo/Mwng2O/G1clt+UUshsERYDil7Vvk5qPVlQbWZuGfoIh1Vorbi8Wc
	 /iWZFixCDzPVQrIBCKwDPnTdl2FtcbE+v8mBBJWrFsy5NgugPxT5h+bL/eMl+ayfZyb5q
	 2iw/oafAeHsyfE215XnzGDUgb+aXuqQ88xtmyn7GwkWIw8NYSwNwj5s4LTvAyMZS6+3QP
	 I83x28Tl0BJ+jaiQKQhKqw9euc48BZYpMIdCVH23g4XMSArYXnhG361fpgXf5YN2/NBUq
	 M/eZAOP8smikmqXMCn55vYWUdFDnMkNon2P5J7Qc6rJ32rvvC6ktzYS1apDLCEkrHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I1E3ZoXH;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3188606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3188606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I1E3ZoXH
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-866122ebdacso1465835a34.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407647; x=1798012447; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3b0UI63L+DsWvvY5HmGcSoAtGbv8NYR74lV/7lJjYEY=;
        b=I1E3ZoXHDFI6ByK8b3zpjjp/++iRtl+LELmJTX/R9sw9yivJIb4ASBbYMSORKjlAR7
         g/As1QRZv6rxR2lOmGXMZ5jLbhfmscHB1gRTxuH91Gi6dermOUoLiY9Zyq7pPKQ3MNE6
         vCmDVRnr+vnyEWo4uCLb37Jq9oLyS4DT8c/x0NQgieuVbl1QTqJQtuvNNcKzZukfKF1p
         Ii8I3ZtNbA1jgeru4bf5KNmLmLkCDBrlsFGGM34GRtTwh3hoUOi9v42tmpXA2Axo2yBO
         pkHRcKfPslCMeOqA/59wg9VklBq6PWj9kL+BNJh5gVohBDNKufq31l4TWXha0cJK+ELv
         j/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407647; x=1798012447;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3b0UI63L+DsWvvY5HmGcSoAtGbv8NYR74lV/7lJjYEY=;
        b=F9a5ErZ4Hgd1pxrD9fdgaO+ObFod0yAYZU1kzJsGCwUMY6hIMxus4Hxa4RksvB4MfX
         LHRbMAT/9WKiuqNgMvQYB84r6J08MvEuMATYwT+ecccp56lMyfQT1F+hTwtWh5ZQTk2i
         AUk6wy8/YeTe5Ojq2Gz4LEmDvN6F4tGUhBkj4kDXaSQfN/yq9QE4hliZEYzRvLOaIaTM
         c8D+lEQu5C3DTu59EDc3dJg4m5zPUFcso6NjOyjYXVmYIICk/r9kF6PhnGqioKfFnnbe
         NOJ+G9Y2aAa5cb97mWs0ECmAUqisG8hiPpaViD8OJEpU5qvXdvdzVzl253s3iJsjy9ym
         QOlQ==
X-Forwarded-Encrypted: i=1; AL+hErGfYi0ekUgvRiPRjRREN672/ygI3CqL6DpVzQSbORtYbUiBkQtbsQbCdklSjrvrAAKmEtSBARTtu72STaHu5OAx@vger.kernel.org
X-Gm-Message-State: AB4q+uG2OkfXmyGzZqHRLKpSdPH1LMIU5xzaUwv8A2dNrzjVBUq7PegF
	RQAj6rXIfAdmh/msV5SMBiL0DWY9ZfyJryQOoyVCaYC8ny8OWuabBMjWNd3oCYby8s9HApXRqGs
	diYfixLEzMQ==
X-Received: from otjf4-n2.prod.google.com ([2002:a05:6830:a0c4:20b0:866:22f1:2d05])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:6411:b0:862:cae6:db27
 with SMTP id 46e09a7af769-8661c9ddc44mr1199296a34.2.1797407646619; Tue, 15
 Dec 2026 23:54:06 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:43 -0800
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216075243.1039370-10-irogers@google.com>
Subject: [PATCH v3 9/9] perf test: Expand stat_bpf_counters_cgrp.sh for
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
- check_many_events: on Linux 6.4+ with readable vmlinux BTF, probe with
  129 events on CPU 0 to detect libbpf < 1.2 or unsupported kfunc JIT,
  and verify 150 cpu-clock events (> legacy 128 limit) stay on BPF
  counters and produce 150 counted lines.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../tests/shell/stat_bpf_counters_cgrp.sh     | 96 +++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
index d1b4632c17a3..fd9baaa6780f 100755
--- a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
+++ b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
@@ -72,10 +72,106 @@ check_evlist_expand()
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
+	# rejects kfunc calls (-ENOTSUPP / -EOPNOTSUPP). Use >128 events on a
+	# single CPU so cmd_stat() runs the bpf_iter_num probe.
+	many_probe_events=$(printf 'cpu-clock,%.0s' {1..128})cpu-clock
+	many_probe=$(perf stat -v -C 0 --bpf-counters --for-each-cgroup / \
+		-e "${many_probe_events}" true 2>&1 || true)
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
2.98.0.rc1.278.g4ba0cf19fe-goog

