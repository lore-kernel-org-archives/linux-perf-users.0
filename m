Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227695;
	b=IVAbHhX15U3I6oARg8ZFwDBioiNR90kwf1QA//c52ojO/9Hgy4LOI3ttgtS9wyseZ4sU
	 n7y6uZmKrWs0mFGW8/dOnmoJz2Yaup0EQdpPcE811fXk2WHUp794xUhT60of8wfDnrUSO
	 5SFpcHoaLerDoJuNlGP2OHytOBsgdL2apr6kuYNHxcvrUOntbDF4dUaoX2FI7xv18IHlD
	 +cwGXypUPX9uNAkDs17BoadXb56zkVW9yoJ2Tdlc+x+s8DJPI+UBEadKBkwV3cr5lLimA
	 VbsVLQlcuDMmvoXITZzWQlTbtauGWW3IrTk6Ol9MQ9W1PjSTxRzKvvXPTvUJoCtPzFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hJo6dlIhPMOLGgOlMHNkiyfW5/M+pn7V9tL4hg4eWnI=;
	b=HfPBzIiquVkARK+dH0CsalFd6X6C/hKkiHJ59vJd/DdjYTarwP2L24MV5p4yU/pM/BZU
	 VMytPKOmc5sLEX0ZkxpJPitco5bN12+uv+C0V8ULlFRYMHNIO2ckxoXbNDWikEEMdu1y5
	 pzN2ntFqEI6iWreppD+wnEzKvKlIEyhan9qCSDKlK0avcmx2AOPNPqoDCm29Vq/CSl5BS
	 V8RuwE0k7suNky/YZZz6DG8qTYu6EZqPa0KRRQM9SkAMyEyi98dPZERL/ID13jb6zIplj
	 AeJvwxaCExI60aUPFUxksmr04HoEWsWSwW40NTxhInRHr2IChrN0j2J+Mta6K3gerhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ldRJAjHD;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631BF606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ldRJAjHD
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so4154890b6e.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227694; x=1797832494; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJo6dlIhPMOLGgOlMHNkiyfW5/M+pn7V9tL4hg4eWnI=;
        b=ldRJAjHDZoT0h9SLmPuNTteRC6UbjaYVNi2S18BbO2/Y9GoxG8w/DI7PReDOzQ3h08
         gHf+VFVgIo6xcJP+6FSXok85ZtSDmD6CjMtmB8++k2M2RvGMHss5MQt5lAlqWp7atOQs
         38lw4D9E148bjrO/Eh2xXlAZ2EyQT7hh33nkl7RsnQVC1khm5f/jq9+masEMHK/6fgk8
         Ypx3ydvBeHjHPe9mFi5xNoNQEJFzAJByJrbODKT8Cfm5qFZ7rHYfl7NeAurWdigKv6cx
         bliRaoss+7aFJT6+BkWH8lYu0CoMiGwQxDLKrfsCxKXwZai1wbzeOfLLa3j+vqi2YRWn
         02xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227694; x=1797832494;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJo6dlIhPMOLGgOlMHNkiyfW5/M+pn7V9tL4hg4eWnI=;
        b=2n023qbA+BlcMeehawQ3gdTc91N7HmYZ7t1s3o5/ls/IopI+FDl+FRDIFpgbtMX7Sr
         Asi4xIMFc7NglJdT/ts2ohOZMBHx1fP6cynt/9Av1AGrpYUSlJmnht+GcRjguLYjgD8H
         sy4Cqoy7WRYXIr/7EcoG6pdEIz/HpaCnIOyzTj3k2k8FL8h8Xu/BDGafB2l+FgZa3EkC
         If61ZfyZB/i72/OBFlQoSpqhG/JLqa/sbfHXR4uIYPXygWyXW94t+tHH/1gsEJM7VzKi
         0CtJ3Yfm9kolDG4NppenlzK4R6U3vxvHQSyutBv2yc31fR326C9S8liATSKXjSut05r5
         K7SQ==
X-Forwarded-Encrypted: i=1; AL+hErHh5yuJOJ79yHj+wwlCe48EclgzsBYNx7Qty4j44ocW4KK+PTnexW2IiCG3U32+KahTmjie1dwloo3fpM9lQGjb@vger.kernel.org
X-Gm-Message-State: APuU4Z+GagHSOuf4XtvvMWBkNGuKiio+EJIVWtGV2tVvth4gATQitVOH
	Qsux8F50L9ejz8RVRFPBjOpftQzIOL9onF8QFMnkfUzmMj87J/YBz56im0uDpppeUgh9sDrPyxK
	DeC5kaDJ84A==
X-Received: from oacqa17.prod.google.com ([2002:a05:6871:e711:b0:4b0:22af:a8bf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:13c6:b0:575:39f9:df7c
 with SMTP id 5614622812f47-57fed857f68mr7054105b6e.2.1797227694218; Sun, 13
 Dec 2026 21:54:54 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:28 -0800
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055428.1575757-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214055428.1575757-7-irogers@google.com>
Subject: [PATCH v1 6/6] perf test: Expand stat_bpf_counters_cgrp.sh for
 multiplexed and >128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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
 .../tests/shell/stat_bpf_counters_cgrp.sh     | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
index d1b4632c17a3..e6c5fbe9eeae 100755
--- a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
+++ b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
@@ -72,10 +72,75 @@ check_evlist_expand()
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
+	multiplex_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${multiplex_events}" -x, sleep 0.2 2>&1)
+	if echo "${multiplex_output}" | grep -q -F "<not "; then
+		echo "Some multiplexed events were not counted"
+		if [ "${verbose}" = "1" ]; then
+			echo "${multiplex_output}"
+		fi
+		exit 1
+	fi
+}
+
+# Verify >128 events stay on BPF counters when bpf_for is supported.
+check_many_events()
+{
+	if [ ! -r /sys/kernel/btf/vmlinux ]; then
+		return 0
+	fi
+	IFS='.-' read -r kmaj kmin _ <<< "$(uname -r)"
+	if [ "${kmaj}" -lt 6 ] || { [ "${kmaj}" -eq 6 ] && [ "${kmin}" -lt 4 ]; }; then
+		return 0
+	fi
+
+	many_events=$(printf 'cpu-clock,%.0s' {1..149})cpu-clock
+	many_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${many_events}" -x, true 2>&1)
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

