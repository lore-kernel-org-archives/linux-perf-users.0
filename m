Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409033;
	b=S1sLZEyAP1RbAzkmb0gGahC4MVr/bPaRJUfzc6ITKCXzEi6rF01Q316O9dWp2UeA33od
	 4Cj6Mk22HjQXHAEIREimcgMURyJ9unLOZuPF4/0jEgH5bWHclFnXWUYz0y1S0ndmfpdcr
	 xkOxC/8nh6uOivvEMG1+iR+yvkNVwUTRHFGs5zGYIpxht1d4YgCnAy78RVxPLCt9TzUa0
	 YJtPU8JoPxcbKI/DMg6TLPY+xs0OeFsgLOxZ/wK8Q5sqNmkbRVNM0zK9NcX+sosP62hfQ
	 EeOmW7HLMcB6vxkrzd4MDsbMxJbwbJgro9p5mtUMdNFDwzqWIUkqk7ggMzgMTW8BVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LNFcpRjhkCTyoyuQL4pp+K592/gSH2T3FvGF61u7C7o=;
	b=v/8XGMhmpNO2nOkcJctm2xuQo63leZXGePMv9SuAg09WwxL/wEMq32O/G1M5KBugM5cl
	 xxdFUrvbrLh3fsj3sgzbEJt2SFvRkNVUCcirE27jaPj/tEE1yei3lbeh7McLy/PnOB3kB
	 UsiTApZ9JS3E3fLlp0BfjX7w76vuVE17Chn9n1nA2nhAi/Iq6D2qS0cW5VFwl7OXAcMBm
	 nrKbdzEiuS3d2ym1/wjMkgRmfZj1QG7X/Y8nNCaCoILT1Kxh+FO4SLH3di5iF/cYVbs4D
	 o7A51RIiE2HquNka+ypnJQ3EqXlkE+ofSp3CwmI2I1LlezDg8lR24z8niqKc0+4ZE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pWfUjEad;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C1A606A32E
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C1A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pWfUjEad
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so3709325c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797409032; x=1798013832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LNFcpRjhkCTyoyuQL4pp+K592/gSH2T3FvGF61u7C7o=;
        b=pWfUjEadyRJOfpDeRt8p8OQ3kQUHpG9XMvf+pGn5xUZ+eLr1saeNHXUMBmdXNc1+N/
         w4C6pjwHIzFdBpQPBbrN8oeievBFfJLJG1ro5PgANLpmgAbBMGBdV1jeaEXRb+4cxHNr
         eFWsiyBTIySjOWfmMmD8c2BCfGqcz80nH/NJGkwckLYTNjgh+fq9Z0X4SzNjNBUdnW4f
         RUtBX04kdY0ukbve+DXIr7RTVmQRbN4+iUSP/lusJ/1aLiqB10eL0sE3LIlM58N7eQ1j
         zgqtG2d9FLpnDJKO5N7Bav4fifZuEMoTEVF8OytReiKJH1oFJzE50co2PtEizLy2Etib
         aeMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409032; x=1798013832;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNFcpRjhkCTyoyuQL4pp+K592/gSH2T3FvGF61u7C7o=;
        b=bxowB8cMJn65O2/n0MF6KcXF9ZgvCb1cDZuiJey3So0MMwIo05dS4LZ4dM2yLtshSv
         5qVLOW4XQ+vHXFa8vL+Fli/V1OOuy4K8eWM2UMVeo5R7OQARjEF3uBfqoNOcxgOpPiqo
         fk/j8RLBHxu2ZSgy5y5G9Phrri0U6Uixs4nCv5Gb0h6eDhyY7bd5sbvWaVuJy2zGEXfJ
         b1AC0+/T7l+gaWPv9OdpDz5CsfmBGTpohgNsC7nJNYCnM0rDl0+iyXouxWfGmQzH4mYZ
         w01lqJqsfk03VvhwPfvYOZONwghAKJ1yu9vhTBFtcnwimiBov8AQpAon8SMT5wVgBJy9
         nXPQ==
X-Forwarded-Encrypted: i=1; AL+hErGGEjDK2WlCW98uqALgv4lHHDJdn0eM1WmYeBfApRG/rLUg2S0sWUjDNsXHl/RqphX70GAp9fbHNrbffdns9l7O@vger.kernel.org
X-Gm-Message-State: AB4q+uFMqGMPkqQd2m3X4amvC6agH/hKkE6HdbePxUfxABjtcA9Io4N8
	Md7FMk7E6YD2/pr+nJsIwq2ohw/EZSVQtmbE0GfKm8GD5WFD3RtE2RzdnzlZ6nI2SfpyjUycFOf
	Qq1tFxrONKA==
X-Received: from dlbsw7.prod.google.com ([2002:a05:7022:3a87:b0:1a7:2bf1:46cc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb9d:10b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1b8ead82493mr1520983c88.7.1797409030920; Wed, 16
 Dec 2026 00:17:10 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:56 -0800
In-Reply-To: <20261216081658.1172967-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216081658.1172967-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216081658.1172967-3-irogers@google.com>
Subject: [PATCH v5 2/4] perf tool_pmu: Add network events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Thomas Richter <tmricht@linux.ibm.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Andi Kleen <ak@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add system-wide tool PMU events to report network statistics from
/proc/net/dev. Since /proc/pid/net/dev reports statistics for the entire
network namespace rather than an individual process, reject opening
these events in per-process or cgroup mode.

The following events are added for both RX (receive) and TX (transmit):
- bytes
- packets
- errors
- drop
- fifo
- frame (RX only) / colls (TX only)
- compressed
- multicast (RX only) / carrier (TX only)

Parse all 16 /proc/net/dev columns in a single pass. When network events
are grouped (PERF_FORMAT_GROUP), read /proc/net/dev once per group and
pre-load subsequent compatible group siblings via
perf_counts__set_loaded(), and synchronize enable/disable transitions
across the group in one pass to avoid repeated /proc/net/dev traversals
and snapshot skew between sibling net_* counters. Track initial and
accumulated values across enable/disable transitions and fold deltas into
accumulated_times on live reads so perf stat reports monotonic deltas
even if a network interface is removed between intervals. Also honor the
group leader's attr.disabled state when opening grouped tool events and
map CPU indices in evsel__enable_cpu(), evsel__disable_cpu(), and
tool_pmu xyarray lookups when single-CPU tool events are grouped with
per-CPU events.

Example output:

  $ perf stat -a -e net_rx_bytes,net_rx_packets,net_tx_bytes \
      -e net_tx_packets -- sleep 0.02

   Performance counter stats for 'system wide':

              16,971      net_rx_bytes
                  10      net_rx_packets
              17,214      net_tx_bytes
                  10      net_tx_packets

         0.017721776 seconds time elapsed

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-stat.c                     |   8 +
 .../pmu-events/arch/common/common/tool.json   |  96 +++
 tools/perf/pmu-events/empty-pmu-events.c      | 610 ++++++++++--------
 tools/perf/util/evlist.c                      |  46 +-
 tools/perf/util/evsel.c                       |  75 ++-
 tools/perf/util/evsel.h                       |   1 +
 tools/perf/util/tool_pmu.c                    | 522 ++++++++++++++-
 tools/perf/util/tool_pmu.h                    |  16 +
 8 files changed, 1056 insertions(+), 318 deletions(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 2647878b8711..b3a8352da610 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -768,6 +768,14 @@ static int create_perf_stat_counter(struct evsel *evse=
l,
=20
 		if (target__enable_on_exec(&target))
 			attr->enable_on_exec =3D 1;
+	} else if (evsel__is_tool(evsel)) {
+		/*
+		 * A tool member on an earlier CPU may be opened before a group
+		 * leader whose CPU map starts on a higher CPU (e.g. hybrid
+		 * PMUs). Mark the leader disabled early so
+		 * evsel__tool_pmu_open() sees the group's initial state.
+		 */
+		leader->core.attr.disabled =3D 1;
 	}
=20
 	return evsel__open_per_cpu_and_thread(evsel, evsel__cpus(evsel), cpu_map_=
idx,
diff --git a/tools/perf/pmu-events/arch/common/common/tool.json b/tools/per=
f/pmu-events/arch/common/common/tool.json
index 9e0e89553847..a332cbf842f7 100644
--- a/tools/perf/pmu-events/arch/common/common/tool.json
+++ b/tools/perf/pmu-events/arch/common/common/tool.json
@@ -238,5 +238,101 @@
     "EventName": "memory_uss",
     "BriefDescription": "Unique Set Size (USS) in bytes",
     "ConfigCode": "40"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_bytes",
+    "BriefDescription": "System-wide network received bytes",
+    "ConfigCode": "41"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_packets",
+    "BriefDescription": "System-wide network received packets",
+    "ConfigCode": "42"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_errors",
+    "BriefDescription": "System-wide network received errors",
+    "ConfigCode": "43"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_drop",
+    "BriefDescription": "System-wide network received dropped packets",
+    "ConfigCode": "44"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_fifo",
+    "BriefDescription": "System-wide network received fifo overruns",
+    "ConfigCode": "45"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_frame",
+    "BriefDescription": "System-wide network received framing errors",
+    "ConfigCode": "46"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_compressed",
+    "BriefDescription": "System-wide network received compressed packets",
+    "ConfigCode": "47"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_rx_multicast",
+    "BriefDescription": "System-wide network received multicast packets",
+    "ConfigCode": "48"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_bytes",
+    "BriefDescription": "System-wide network transmitted bytes",
+    "ConfigCode": "49"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_packets",
+    "BriefDescription": "System-wide network transmitted packets",
+    "ConfigCode": "50"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_errors",
+    "BriefDescription": "System-wide network transmitted errors",
+    "ConfigCode": "51"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_drop",
+    "BriefDescription": "System-wide network transmitted dropped packets",
+    "ConfigCode": "52"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_fifo",
+    "BriefDescription": "System-wide network transmitted fifo overruns",
+    "ConfigCode": "53"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_colls",
+    "BriefDescription": "System-wide network transmitted collisions",
+    "ConfigCode": "54"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_carrier",
+    "BriefDescription": "System-wide network transmitted carrier losses",
+    "ConfigCode": "55"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "net_tx_compressed",
+    "BriefDescription": "System-wide network transmitted compressed packet=
s",
+    "ConfigCode": "56"
   }
 ]
diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-even=
ts/empty-pmu-events.c
index 99671326f060..65cc263d1729 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -2427,280 +2427,312 @@ static const char big_c_string[] =3D
 /* offset=3D120392 */
 "minor-faults\000software\000Number of minor page faults. Minor faults don=
't require I/O to handle\000config=3D5\000\00000\000\000\000\000\000"
 /* offset=3D120501 */
+"net_rx_bytes\000tool\000System-wide network received bytes\000config=3D0x=
29\000\00000\000\000\000\000\000"
+/* offset=3D120574 */
+"net_rx_compressed\000tool\000System-wide network received compressed pack=
ets\000config=3D0x2f\000\00000\000\000\000\000\000"
+/* offset=3D120665 */
+"net_rx_drop\000tool\000System-wide network received dropped packets\000co=
nfig=3D0x2c\000\00000\000\000\000\000\000"
+/* offset=3D120747 */
+"net_rx_errors\000tool\000System-wide network received errors\000config=3D=
0x2b\000\00000\000\000\000\000\000"
+/* offset=3D120822 */
+"net_rx_fifo\000tool\000System-wide network received fifo overruns\000conf=
ig=3D0x2d\000\00000\000\000\000\000\000"
+/* offset=3D120902 */
+"net_rx_frame\000tool\000System-wide network received framing errors\000co=
nfig=3D0x2e\000\00000\000\000\000\000\000"
+/* offset=3D120984 */
+"net_rx_multicast\000tool\000System-wide network received multicast packet=
s\000config=3D0x30\000\00000\000\000\000\000\000"
+/* offset=3D121073 */
+"net_rx_packets\000tool\000System-wide network received packets\000config=
=3D0x2a\000\00000\000\000\000\000\000"
+/* offset=3D121150 */
+"net_tx_bytes\000tool\000System-wide network transmitted bytes\000config=
=3D0x31\000\00000\000\000\000\000\000"
+/* offset=3D121226 */
+"net_tx_carrier\000tool\000System-wide network transmitted carrier losses\=
000config=3D0x37\000\00000\000\000\000\000\000"
+/* offset=3D121313 */
+"net_tx_colls\000tool\000System-wide network transmitted collisions\000con=
fig=3D0x36\000\00000\000\000\000\000\000"
+/* offset=3D121394 */
+"net_tx_compressed\000tool\000System-wide network transmitted compressed p=
ackets\000config=3D0x38\000\00000\000\000\000\000\000"
+/* offset=3D121488 */
+"net_tx_drop\000tool\000System-wide network transmitted dropped packets\00=
0config=3D0x34\000\00000\000\000\000\000\000"
+/* offset=3D121573 */
+"net_tx_errors\000tool\000System-wide network transmitted errors\000config=
=3D0x33\000\00000\000\000\000\000\000"
+/* offset=3D121651 */
+"net_tx_fifo\000tool\000System-wide network transmitted fifo overruns\000c=
onfig=3D0x35\000\00000\000\000\000\000\000"
+/* offset=3D121734 */
+"net_tx_packets\000tool\000System-wide network transmitted packets\000conf=
ig=3D0x32\000\00000\000\000\000\000\000"
+/* offset=3D121814 */
 "node\000legacy cache\000Local memory read accesses\000legacy-cache-config=
=3D6\000\00010\000\000\000\000\000"
-/* offset=3D120576 */
+/* offset=3D121889 */
 "node-access\000legacy cache\000Local memory read accesses\000legacy-cache=
-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D120658 */
+/* offset=3D121971 */
 "node-load\000legacy cache\000Local memory read accesses\000legacy-cache-c=
onfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D120738 */
+/* offset=3D122051 */
 "node-load-access\000legacy cache\000Local memory read accesses\000legacy-=
cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D120825 */
+/* offset=3D122138 */
 "node-load-miss\000legacy cache\000Local memory read misses\000legacy-cach=
e-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D120914 */
+/* offset=3D122227 */
 "node-load-misses\000legacy cache\000Local memory read misses\000legacy-ca=
che-config=3D0x10006\000\00000\000\000\000\000\000"
-/* offset=3D121005 */
+/* offset=3D122318 */
 "node-load-ops\000legacy cache\000Local memory read accesses\000legacy-cac=
he-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121089 */
+/* offset=3D122402 */
 "node-load-reference\000legacy cache\000Local memory read accesses\000lega=
cy-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121179 */
+/* offset=3D122492 */
 "node-load-refs\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121264 */
+/* offset=3D122577 */
 "node-loads\000legacy cache\000Local memory read accesses\000legacy-cache-=
config=3D6\000\00000\000\000\000\000\000"
-/* offset=3D121345 */
+/* offset=3D122658 */
 "node-loads-access\000legacy cache\000Local memory read accesses\000legacy=
-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121433 */
+/* offset=3D122746 */
 "node-loads-miss\000legacy cache\000Local memory read misses\000legacy-cac=
he-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D121523 */
+/* offset=3D122836 */
 "node-loads-misses\000legacy cache\000Local memory read misses\000legacy-c=
ache-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D121615 */
+/* offset=3D122928 */
 "node-loads-ops\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121700 */
+/* offset=3D123013 */
 "node-loads-reference\000legacy cache\000Local memory read accesses\000leg=
acy-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121791 */
+/* offset=3D123104 */
 "node-loads-refs\000legacy cache\000Local memory read accesses\000legacy-c=
ache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121877 */
+/* offset=3D123190 */
 "node-miss\000legacy cache\000Local memory read misses\000legacy-cache-con=
fig=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D121961 */
+/* offset=3D123274 */
 "node-misses\000legacy cache\000Local memory read misses\000legacy-cache-c=
onfig=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D122047 */
+/* offset=3D123360 */
 "node-ops\000legacy cache\000Local memory read accesses\000legacy-cache-co=
nfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D122126 */
+/* offset=3D123439 */
 "node-prefetch\000legacy cache\000Local memory prefetch accesses\000legacy=
-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122218 */
+/* offset=3D123531 */
 "node-prefetch-access\000legacy cache\000Local memory prefetch accesses\00=
0legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122317 */
+/* offset=3D123630 */
 "node-prefetch-miss\000legacy cache\000Local memory prefetch misses\000leg=
acy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D122414 */
+/* offset=3D123727 */
 "node-prefetch-misses\000legacy cache\000Local memory prefetch misses\000l=
egacy-cache-config=3D0x10206\000\00000\000\000\000\000\000"
-/* offset=3D122513 */
+/* offset=3D123826 */
 "node-prefetch-ops\000legacy cache\000Local memory prefetch accesses\000le=
gacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122609 */
+/* offset=3D123922 */
 "node-prefetch-reference\000legacy cache\000Local memory prefetch accesses=
\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122711 */
+/* offset=3D124024 */
 "node-prefetch-refs\000legacy cache\000Local memory prefetch accesses\000l=
egacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122808 */
+/* offset=3D124121 */
 "node-prefetches\000legacy cache\000Local memory prefetch accesses\000lega=
cy-cache-config=3D0x206\000\00000\000\000\000\000\000"
-/* offset=3D122902 */
+/* offset=3D124215 */
 "node-prefetches-access\000legacy cache\000Local memory prefetch accesses\=
000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123003 */
+/* offset=3D124316 */
 "node-prefetches-miss\000legacy cache\000Local memory prefetch misses\000l=
egacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D123102 */
+/* offset=3D124415 */
 "node-prefetches-misses\000legacy cache\000Local memory prefetch misses\00=
0legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D123203 */
+/* offset=3D124516 */
 "node-prefetches-ops\000legacy cache\000Local memory prefetch accesses\000=
legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123301 */
+/* offset=3D124614 */
 "node-prefetches-reference\000legacy cache\000Local memory prefetch access=
es\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123405 */
+/* offset=3D124718 */
 "node-prefetches-refs\000legacy cache\000Local memory prefetch accesses\00=
0legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123504 */
+/* offset=3D124817 */
 "node-read\000legacy cache\000Local memory read accesses\000legacy-cache-c=
onfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D123584 */
+/* offset=3D124897 */
 "node-read-access\000legacy cache\000Local memory read accesses\000legacy-=
cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D123671 */
+/* offset=3D124984 */
 "node-read-miss\000legacy cache\000Local memory read misses\000legacy-cach=
e-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D123760 */
+/* offset=3D125073 */
 "node-read-misses\000legacy cache\000Local memory read misses\000legacy-ca=
che-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D123851 */
+/* offset=3D125164 */
 "node-read-ops\000legacy cache\000Local memory read accesses\000legacy-cac=
he-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D123935 */
+/* offset=3D125248 */
 "node-read-reference\000legacy cache\000Local memory read accesses\000lega=
cy-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D124025 */
+/* offset=3D125338 */
 "node-read-refs\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D124110 */
+/* offset=3D125423 */
 "node-reference\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D124195 */
+/* offset=3D125508 */
 "node-refs\000legacy cache\000Local memory read accesses\000legacy-cache-c=
onfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D124275 */
+/* offset=3D125588 */
 "node-speculative-load\000legacy cache\000Local memory prefetch accesses\0=
00legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D124375 */
+/* offset=3D125688 */
 "node-speculative-load-access\000legacy cache\000Local memory prefetch acc=
esses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D124482 */
+/* offset=3D125795 */
 "node-speculative-load-miss\000legacy cache\000Local memory prefetch misse=
s\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D124587 */
+/* offset=3D125900 */
 "node-speculative-load-misses\000legacy cache\000Local memory prefetch mis=
ses\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D124694 */
+/* offset=3D126007 */
 "node-speculative-load-ops\000legacy cache\000Local memory prefetch access=
es\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D124798 */
+/* offset=3D126111 */
 "node-speculative-load-reference\000legacy cache\000Local memory prefetch =
accesses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D124908 */
+/* offset=3D126221 */
 "node-speculative-load-refs\000legacy cache\000Local memory prefetch acces=
ses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D125013 */
+/* offset=3D126326 */
 "node-speculative-read\000legacy cache\000Local memory prefetch accesses\0=
00legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D125113 */
+/* offset=3D126426 */
 "node-speculative-read-access\000legacy cache\000Local memory prefetch acc=
esses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D125220 */
+/* offset=3D126533 */
 "node-speculative-read-miss\000legacy cache\000Local memory prefetch misse=
s\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D125325 */
+/* offset=3D126638 */
 "node-speculative-read-misses\000legacy cache\000Local memory prefetch mis=
ses\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D125432 */
+/* offset=3D126745 */
 "node-speculative-read-ops\000legacy cache\000Local memory prefetch access=
es\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D125536 */
+/* offset=3D126849 */
 "node-speculative-read-reference\000legacy cache\000Local memory prefetch =
accesses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D125646 */
+/* offset=3D126959 */
 "node-speculative-read-refs\000legacy cache\000Local memory prefetch acces=
ses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D125751 */
+/* offset=3D127064 */
 "node-store\000legacy cache\000Local memory write accesses\000legacy-cache=
-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D125837 */
+/* offset=3D127150 */
 "node-store-access\000legacy cache\000Local memory write accesses\000legac=
y-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D125930 */
+/* offset=3D127243 */
 "node-store-miss\000legacy cache\000Local memory write misses\000legacy-ca=
che-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D126021 */
+/* offset=3D127334 */
 "node-store-misses\000legacy cache\000Local memory write misses\000legacy-=
cache-config=3D0x10106\000\00000\000\000\000\000\000"
-/* offset=3D126114 */
+/* offset=3D127427 */
 "node-store-ops\000legacy cache\000Local memory write accesses\000legacy-c=
ache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D126204 */
+/* offset=3D127517 */
 "node-store-reference\000legacy cache\000Local memory write accesses\000le=
gacy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D126300 */
+/* offset=3D127613 */
 "node-store-refs\000legacy cache\000Local memory write accesses\000legacy-=
cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D126391 */
+/* offset=3D127704 */
 "node-stores\000legacy cache\000Local memory write accesses\000legacy-cach=
e-config=3D0x106\000\00000\000\000\000\000\000"
-/* offset=3D126478 */
+/* offset=3D127791 */
 "node-stores-access\000legacy cache\000Local memory write accesses\000lega=
cy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D126572 */
+/* offset=3D127885 */
 "node-stores-miss\000legacy cache\000Local memory write misses\000legacy-c=
ache-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D126664 */
+/* offset=3D127977 */
 "node-stores-misses\000legacy cache\000Local memory write misses\000legacy=
-cache-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D126758 */
+/* offset=3D128071 */
 "node-stores-ops\000legacy cache\000Local memory write accesses\000legacy-=
cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D126849 */
+/* offset=3D128162 */
 "node-stores-reference\000legacy cache\000Local memory write accesses\000l=
egacy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D126946 */
+/* offset=3D128259 */
 "node-stores-refs\000legacy cache\000Local memory write accesses\000legacy=
-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D127038 */
+/* offset=3D128351 */
 "node-write\000legacy cache\000Local memory write accesses\000legacy-cache=
-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D127124 */
+/* offset=3D128437 */
 "node-write-access\000legacy cache\000Local memory write accesses\000legac=
y-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D127217 */
+/* offset=3D128530 */
 "node-write-miss\000legacy cache\000Local memory write misses\000legacy-ca=
che-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D127308 */
+/* offset=3D128621 */
 "node-write-misses\000legacy cache\000Local memory write misses\000legacy-=
cache-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D127401 */
+/* offset=3D128714 */
 "node-write-ops\000legacy cache\000Local memory write accesses\000legacy-c=
ache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D127491 */
+/* offset=3D128804 */
 "node-write-reference\000legacy cache\000Local memory write accesses\000le=
gacy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D127587 */
+/* offset=3D128900 */
 "node-write-refs\000legacy cache\000Local memory write accesses\000legacy-=
cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D127678 */
+/* offset=3D128991 */
 "num_cores\000tool\000Number of cores. A core consists of 1 or more thread=
, with each thread being associated with a logical Linux CPU\000config=3D5\=
000\00000\000\000\000\000\000"
-/* offset=3D127823 */
+/* offset=3D129136 */
 "num_cpus\000tool\000Number of logical Linux CPUs. There may be multiple s=
uch CPUs on a core\000config=3D6\000\00000\000\000\000\000\000"
-/* offset=3D127926 */
+/* offset=3D129239 */
 "num_cpus_online\000tool\000Number of online logical Linux CPUs. There may=
 be multiple such CPUs on a core\000config=3D7\000\00000\000\000\000\000\00=
0"
-/* offset=3D128043 */
+/* offset=3D129356 */
 "num_dies\000tool\000Number of dies. Each die has 1 or more cores\000confi=
g=3D8\000\00000\000\000\000\000\000"
-/* offset=3D128119 */
+/* offset=3D129432 */
 "num_packages\000tool\000Number of packages. Each package has 1 or more di=
e\000config=3D9\000\00000\000\000\000\000\000"
-/* offset=3D128205 */
+/* offset=3D129518 */
 "page-faults\000software\000Number of page faults [This event is an alias =
of faults]\000config=3D2\000\00000\000\000\000\000\000"
-/* offset=3D128300 */
+/* offset=3D129613 */
 "ref-cycles\000legacy hardware\000Total cycles; not affected by CPU freque=
ncy scaling\000legacy-hardware-config=3D9\000\00000\000\000\000\000\000"
-/* offset=3D128412 */
+/* offset=3D129725 */
 "segment_reg_loads.any\000other\000Number of segment register loads\000eve=
nt=3D6,period=3D200000,umask=3D0x80\000\00000\000\000\000\000\000"
-/* offset=3D128514 */
+/* offset=3D129827 */
 "slots\000tool\000Number of functional units that in parallel can execute =
parts of an instruction\000config=3D0xa\000\00000\000\000\000\000\000"
-/* offset=3D128624 */
+/* offset=3D129937 */
 "smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading) i=
s enable otherwise 0\000config=3D0xb\000\00000\000\000\000\000\000"
-/* offset=3D128731 */
+/* offset=3D130044 */
 "stalled-cycles-backend\000legacy hardware\000Stalled cycles during retire=
ment [This event is an alias of idle-cycles-backend]\000legacy-hardware-con=
fig=3D8\000\00000\000\000\000\000\000"
-/* offset=3D128884 */
+/* offset=3D130197 */
 "stalled-cycles-frontend\000legacy hardware\000Stalled cycles during issue=
 [This event is an alias of idle-cycles-frontend]\000legacy-hardware-config=
=3D7\000\00000\000\000\000\000\000"
-/* offset=3D129034 */
+/* offset=3D130347 */
 "sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=3D0x=
2c\0000x01\00000\000\000\000\000\000"
-/* offset=3D129111 */
+/* offset=3D130424 */
 "sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in firs=
t lookup result (high priority)\000eventid=3D1,type=3D5\000(434|436|43c|43a=
).*\00000\000\000\000\000\000"
-/* offset=3D129254 */
+/* offset=3D130567 */
 "sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=3D0=
x2b\000v8\00000\000\000\000\000\000"
-/* offset=3D129330 */
+/* offset=3D130643 */
 "system_time\000tool\000System/kernel time in nanoseconds\000config=3D3\00=
0\00000\000\000\000\000\000"
-/* offset=3D129398 */
+/* offset=3D130711 */
 "system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) increase=
s per second\000config=3D0xc\000\00000\000\000\000\000\000"
-/* offset=3D129497 */
+/* offset=3D130810 */
 "target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes\00=
0config=3D0xe\000\00000\000\000\000\000\000"
-/* offset=3D129581 */
+/* offset=3D130894 */
 "task-clock\000software\000Per-task high-resolution timer based event\000c=
onfig=3D1\000\000001e-6msec\000\000\000\000\000"
-/* offset=3D129669 */
+/* offset=3D130982 */
 "unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop resul=
ted from L3 Eviction which misses in some processor core\000event=3D0x22,um=
ask=3D0x81\000\00000\000\000\000\000\000"
-/* offset=3D129823 */
+/* offset=3D131136 */
 "uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D129893 */
+/* offset=3D131206 */
 "uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7\00=
0\00000\000\000\000\000\000"
-/* offset=3D129961 */
+/* offset=3D131274 */
 "uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\000\0=
0000\000\000\000\000\000"
-/* offset=3D130026 */
+/* offset=3D131339 */
 "uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000eve=
nt=3D0x12\000\00000\000\000\000\000\000"
-/* offset=3D130106 */
+/* offset=3D131419 */
 "user_time\000tool\000User (non-kernel) time in nanoseconds\000config=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D130176 */
+/* offset=3D131489 */
 "CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000"
-/* offset=3D130199 */
+/* offset=3D131512 */
 "CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clock@=
 if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@) / (dur=
ation_time * 1e9)\000\000Average CPU utilization\000\0001CPUs\000\000\000\0=
00011"
-/* offset=3D130385 */
+/* offset=3D131698 */
 "DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\000\=
000\000\000\000\000000"
-/* offset=3D130450 */
+/* offset=3D131763 */
 "DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hit +=
 l2_rqsts.rfo_hit\000\000\000\000\000\000\000\000000"
-/* offset=3D130545 */
+/* offset=3D131858 */
 "DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.dema=
nd_data_rd_hit, 0) + l2_rqsts.pf_miss + l2_rqsts.rfo_miss\000\000\000\000\0=
00\000\000\000000"
-/* offset=3D130680 */
+/* offset=3D131993 */
 "DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\000\=
000\000\000\000\000\000000"
-/* offset=3D130749 */
+/* offset=3D132062 */
 "DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000\00=
0\000\000\000\000\000\000000"
-/* offset=3D130820 */
+/* offset=3D132133 */
 "Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_unh=
alted.thread / 2 * (1 + cpu_clk_unhalted.one_thread_active / cpu_clk_unhalt=
ed.ref_xclk)))\000\000\000\000\000\000\000\000000"
-/* offset=3D130987 */
+/* offset=3D132300 */
 "IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\000\0=
00\000\000\000\000000"
-/* offset=3D131051 */
+/* offset=3D132364 */
 "L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D131123 */
+/* offset=3D132436 */
 "M1\000\000ipc + M2\000\000\000\000\000\000\000\000000"
-/* offset=3D131146 */
+/* offset=3D132459 */
 "M2\000\000ipc + M1\000\000\000\000\000\000\000\000000"
-/* offset=3D131169 */
+/* offset=3D132482 */
 "M3\000\0001 / M3\000\000\000\000\000\000\000\000000"
-/* offset=3D131190 */
+/* offset=3D132503 */
 "Test metricgroup 1\000"
-/* offset=3D131209 */
+/* offset=3D132522 */
 "Test metricgroup 1A\000"
-/* offset=3D131229 */
+/* offset=3D132542 */
 "backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-cyc=
les if has_event(stalled\\-cycles\\-backend) else 0)\000backend_cycles_idle=
 > 0.2\000Backend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D131403 */
+/* offset=3D132716 */
 "branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name\\=
=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\=
-clock@)\000\000Branches per CPU second\000\0001000M/sec\000\000\000\000011=
"
-/* offset=3D131583 */
+/* offset=3D132896 */
 "branch_miss_rate\000Default\000branch\\-misses / branches\000branch_miss_=
rate > 0.05\000Branch miss rate\000\000100%\000\000\000\000001"
-/* offset=3D131687 */
+/* offset=3D133000 */
 "cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D131759 */
+/* offset=3D133072 */
 "cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcontex=
t\\-switches@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #tar=
get_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Context=
 switches per CPU second\000\0001cs/sec\000\000\000\000011"
-/* offset=3D131992 */
+/* offset=3D133305 */
 "cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,nam=
e\\=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtas=
k\\-clock@)\000\000Cycles per CPU second\000\0001GHz\000\000\000\000011"
-/* offset=3D132168 */
+/* offset=3D133481 */
 "dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000\00=
0\000\000\000\000\000000"
-/* offset=3D132233 */
+/* offset=3D133546 */
 "dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000dtlb=
_miss_rate > 0.05\000dTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D132339 */
+/* offset=3D133652 */
 "frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\\-c=
ycles if has_event(stalled\\-cycles\\-frontend) else 0)\000frontend_cycles_=
idle > 0.1\000Frontend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D132518 */
+/* offset=3D133831 */
 "group1\000"
-/* offset=3D132525 */
+/* offset=3D133838 */
 "group1A\000"
-/* offset=3D132533 */
+/* offset=3D133846 */
 "icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\000=
\000\000\000\000\000\000000"
-/* offset=3D132601 */
+/* offset=3D133914 */
 "insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_cycl=
e < 1\000Instructions Per Cycle\000\0001instructions\000\000\000\000001"
-/* offset=3D132714 */
+/* offset=3D134027 */
 "itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000itlb=
_miss_rate > 0.05\000iTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D132820 */
+/* offset=3D134133 */
 "l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses / L1=
\\-dcache\\-prefetches\000l1_prefetch_miss_rate > 0.05\000L1 prefetch miss =
rate\000\000100%\000\000\000\000001"
-/* offset=3D132968 */
+/* offset=3D134281 */
 "l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache\\-=
loads\000l1d_miss_rate > 0.05\000L1D  miss rate\000\000100%\000\000\000\000=
001"
-/* offset=3D133084 */
+/* offset=3D134397 */
 "l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache\\-=
loads\000l1i_miss_rate > 0.05\000L1I miss rate\000\000100%\000\000\000\0000=
01"
-/* offset=3D133199 */
+/* offset=3D134512 */
 "llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_mis=
s_rate > 0.05\000LLC miss rate\000\000100%\000\000\000\000001"
-/* offset=3D133300 */
+/* offset=3D134613 */
 "migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=3D=
cpu\\-migrations@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if =
#target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Pro=
cess migrations to a new CPU per CPU second\000\0001migrations/sec\000\000\=
000\000011"
-/* offset=3D133560 */
+/* offset=3D134873 */
 "page_faults_per_second\000Default\000software@page\\-faults\\,name\\=3Dpa=
ge\\-faults@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #targ=
et_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Page fau=
lts per CPU second\000\0001faults/sec\000\000\000\000011"
-/* offset=3D133791 */
+/* offset=3D135104 */
 "stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-fron=
tend, stalled\\-cycles\\-backend) / instructions if has_event(stalled\\-cyc=
les\\-frontend) & has_event(stalled\\-cycles\\-backend) else (stalled\\-cyc=
les\\-frontend / instructions if has_event(stalled\\-cycles\\-frontend) els=
e (stalled\\-cycles\\-backend / instructions if has_event(stalled\\-cycles\=
\-backend) else 0)))\000\000Max front or backend stalls per instruction\000=
\000\000\000\000\000001"
 ;
=20
@@ -5011,165 +5043,165 @@ static const struct compact_pmu_event pmu_events_=
_common_default_core[] =3D {
 	/* llc-write-refs\000legacy cache\000Last level cache write accesses\000l=
egacy-cach... */
 	{ 117684 },
 	/* node\000legacy cache\000Local memory read accesses\000legacy-cache-con=
fig=3D6\000\... */
-	{ 120501 },
+	{ 121814 },
 	/* node-access\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config... */
-	{ 120576 },
+	{ 121889 },
 	/* node-load\000legacy cache\000Local memory read accesses\000legacy-cach=
e-config=3D6... */
-	{ 120658 },
+	{ 121971 },
 	/* node-load-access\000legacy cache\000Local memory read accesses\000lega=
cy-cache-c... */
-	{ 120738 },
+	{ 122051 },
 	/* node-load-miss\000legacy cache\000Local memory read misses\000legacy-c=
ache-confi... */
-	{ 120825 },
+	{ 122138 },
 	/* node-load-misses\000legacy cache\000Local memory read misses\000legacy=
-cache-con... */
-	{ 120914 },
+	{ 122227 },
 	/* node-load-ops\000legacy cache\000Local memory read accesses\000legacy-=
cache-conf... */
-	{ 121005 },
+	{ 122318 },
 	/* node-load-reference\000legacy cache\000Local memory read accesses\000l=
egacy-cach... */
-	{ 121089 },
+	{ 122402 },
 	/* node-load-refs\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 121179 },
+	{ 122492 },
 	/* node-loads\000legacy cache\000Local memory read accesses\000legacy-cac=
he-config=3D... */
-	{ 121264 },
+	{ 122577 },
 	/* node-loads-access\000legacy cache\000Local memory read accesses\000leg=
acy-cache-... */
-	{ 121345 },
+	{ 122658 },
 	/* node-loads-miss\000legacy cache\000Local memory read misses\000legacy-=
cache-conf... */
-	{ 121433 },
+	{ 122746 },
 	/* node-loads-misses\000legacy cache\000Local memory read misses\000legac=
y-cache-co... */
-	{ 121523 },
+	{ 122836 },
 	/* node-loads-ops\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 121615 },
+	{ 122928 },
 	/* node-loads-reference\000legacy cache\000Local memory read accesses\000=
legacy-cac... */
-	{ 121700 },
+	{ 123013 },
 	/* node-loads-refs\000legacy cache\000Local memory read accesses\000legac=
y-cache-co... */
-	{ 121791 },
+	{ 123104 },
 	/* node-miss\000legacy cache\000Local memory read misses\000legacy-cache-=
config=3D0x1... */
-	{ 121877 },
+	{ 123190 },
 	/* node-misses\000legacy cache\000Local memory read misses\000legacy-cach=
e-config=3D0... */
-	{ 121961 },
+	{ 123274 },
 	/* node-ops\000legacy cache\000Local memory read accesses\000legacy-cache=
-config=3D6\... */
-	{ 122047 },
+	{ 123360 },
 	/* node-prefetch\000legacy cache\000Local memory prefetch accesses\000leg=
acy-cache-... */
-	{ 122126 },
+	{ 123439 },
 	/* node-prefetch-access\000legacy cache\000Local memory prefetch accesses=
\000legacy... */
-	{ 122218 },
+	{ 123531 },
 	/* node-prefetch-miss\000legacy cache\000Local memory prefetch misses\000=
legacy-cac... */
-	{ 122317 },
+	{ 123630 },
 	/* node-prefetch-misses\000legacy cache\000Local memory prefetch misses\0=
00legacy-c... */
-	{ 122414 },
+	{ 123727 },
 	/* node-prefetch-ops\000legacy cache\000Local memory prefetch accesses\00=
0legacy-ca... */
-	{ 122513 },
+	{ 123826 },
 	/* node-prefetch-reference\000legacy cache\000Local memory prefetch acces=
ses\000leg... */
-	{ 122609 },
+	{ 123922 },
 	/* node-prefetch-refs\000legacy cache\000Local memory prefetch accesses\0=
00legacy-c... */
-	{ 122711 },
+	{ 124024 },
 	/* node-prefetches\000legacy cache\000Local memory prefetch accesses\000l=
egacy-cach... */
-	{ 122808 },
+	{ 124121 },
 	/* node-prefetches-access\000legacy cache\000Local memory prefetch access=
es\000lega... */
-	{ 122902 },
+	{ 124215 },
 	/* node-prefetches-miss\000legacy cache\000Local memory prefetch misses\0=
00legacy-c... */
-	{ 123003 },
+	{ 124316 },
 	/* node-prefetches-misses\000legacy cache\000Local memory prefetch misses=
\000legacy... */
-	{ 123102 },
+	{ 124415 },
 	/* node-prefetches-ops\000legacy cache\000Local memory prefetch accesses\=
000legacy-... */
-	{ 123203 },
+	{ 124516 },
 	/* node-prefetches-reference\000legacy cache\000Local memory prefetch acc=
esses\000l... */
-	{ 123301 },
+	{ 124614 },
 	/* node-prefetches-refs\000legacy cache\000Local memory prefetch accesses=
\000legacy... */
-	{ 123405 },
+	{ 124718 },
 	/* node-read\000legacy cache\000Local memory read accesses\000legacy-cach=
e-config=3D6... */
-	{ 123504 },
+	{ 124817 },
 	/* node-read-access\000legacy cache\000Local memory read accesses\000lega=
cy-cache-c... */
-	{ 123584 },
+	{ 124897 },
 	/* node-read-miss\000legacy cache\000Local memory read misses\000legacy-c=
ache-confi... */
-	{ 123671 },
+	{ 124984 },
 	/* node-read-misses\000legacy cache\000Local memory read misses\000legacy=
-cache-con... */
-	{ 123760 },
+	{ 125073 },
 	/* node-read-ops\000legacy cache\000Local memory read accesses\000legacy-=
cache-conf... */
-	{ 123851 },
+	{ 125164 },
 	/* node-read-reference\000legacy cache\000Local memory read accesses\000l=
egacy-cach... */
-	{ 123935 },
+	{ 125248 },
 	/* node-read-refs\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 124025 },
+	{ 125338 },
 	/* node-reference\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 124110 },
+	{ 125423 },
 	/* node-refs\000legacy cache\000Local memory read accesses\000legacy-cach=
e-config=3D6... */
-	{ 124195 },
+	{ 125508 },
 	/* node-speculative-load\000legacy cache\000Local memory prefetch accesse=
s\000legac... */
-	{ 124275 },
+	{ 125588 },
 	/* node-speculative-load-access\000legacy cache\000Local memory prefetch =
accesses\0... */
-	{ 124375 },
+	{ 125688 },
 	/* node-speculative-load-miss\000legacy cache\000Local memory prefetch mi=
sses\000le... */
-	{ 124482 },
+	{ 125795 },
 	/* node-speculative-load-misses\000legacy cache\000Local memory prefetch =
misses\000... */
-	{ 124587 },
+	{ 125900 },
 	/* node-speculative-load-ops\000legacy cache\000Local memory prefetch acc=
esses\000l... */
-	{ 124694 },
+	{ 126007 },
 	/* node-speculative-load-reference\000legacy cache\000Local memory prefet=
ch accesse... */
-	{ 124798 },
+	{ 126111 },
 	/* node-speculative-load-refs\000legacy cache\000Local memory prefetch ac=
cesses\000... */
-	{ 124908 },
+	{ 126221 },
 	/* node-speculative-read\000legacy cache\000Local memory prefetch accesse=
s\000legac... */
-	{ 125013 },
+	{ 126326 },
 	/* node-speculative-read-access\000legacy cache\000Local memory prefetch =
accesses\0... */
-	{ 125113 },
+	{ 126426 },
 	/* node-speculative-read-miss\000legacy cache\000Local memory prefetch mi=
sses\000le... */
-	{ 125220 },
+	{ 126533 },
 	/* node-speculative-read-misses\000legacy cache\000Local memory prefetch =
misses\000... */
-	{ 125325 },
+	{ 126638 },
 	/* node-speculative-read-ops\000legacy cache\000Local memory prefetch acc=
esses\000l... */
-	{ 125432 },
+	{ 126745 },
 	/* node-speculative-read-reference\000legacy cache\000Local memory prefet=
ch accesse... */
-	{ 125536 },
+	{ 126849 },
 	/* node-speculative-read-refs\000legacy cache\000Local memory prefetch ac=
cesses\000... */
-	{ 125646 },
+	{ 126959 },
 	/* node-store\000legacy cache\000Local memory write accesses\000legacy-ca=
che-config... */
-	{ 125751 },
+	{ 127064 },
 	/* node-store-access\000legacy cache\000Local memory write accesses\000le=
gacy-cache... */
-	{ 125837 },
+	{ 127150 },
 	/* node-store-miss\000legacy cache\000Local memory write misses\000legacy=
-cache-con... */
-	{ 125930 },
+	{ 127243 },
 	/* node-store-misses\000legacy cache\000Local memory write misses\000lega=
cy-cache-c... */
-	{ 126021 },
+	{ 127334 },
 	/* node-store-ops\000legacy cache\000Local memory write accesses\000legac=
y-cache-co... */
-	{ 126114 },
+	{ 127427 },
 	/* node-store-reference\000legacy cache\000Local memory write accesses\00=
0legacy-ca... */
-	{ 126204 },
+	{ 127517 },
 	/* node-store-refs\000legacy cache\000Local memory write accesses\000lega=
cy-cache-c... */
-	{ 126300 },
+	{ 127613 },
 	/* node-stores\000legacy cache\000Local memory write accesses\000legacy-c=
ache-confi... */
-	{ 126391 },
+	{ 127704 },
 	/* node-stores-access\000legacy cache\000Local memory write accesses\000l=
egacy-cach... */
-	{ 126478 },
+	{ 127791 },
 	/* node-stores-miss\000legacy cache\000Local memory write misses\000legac=
y-cache-co... */
-	{ 126572 },
+	{ 127885 },
 	/* node-stores-misses\000legacy cache\000Local memory write misses\000leg=
acy-cache-... */
-	{ 126664 },
+	{ 127977 },
 	/* node-stores-ops\000legacy cache\000Local memory write accesses\000lega=
cy-cache-c... */
-	{ 126758 },
+	{ 128071 },
 	/* node-stores-reference\000legacy cache\000Local memory write accesses\0=
00legacy-c... */
-	{ 126849 },
+	{ 128162 },
 	/* node-stores-refs\000legacy cache\000Local memory write accesses\000leg=
acy-cache-... */
-	{ 126946 },
+	{ 128259 },
 	/* node-write\000legacy cache\000Local memory write accesses\000legacy-ca=
che-config... */
-	{ 127038 },
+	{ 128351 },
 	/* node-write-access\000legacy cache\000Local memory write accesses\000le=
gacy-cache... */
-	{ 127124 },
+	{ 128437 },
 	/* node-write-miss\000legacy cache\000Local memory write misses\000legacy=
-cache-con... */
-	{ 127217 },
+	{ 128530 },
 	/* node-write-misses\000legacy cache\000Local memory write misses\000lega=
cy-cache-c... */
-	{ 127308 },
+	{ 128621 },
 	/* node-write-ops\000legacy cache\000Local memory write accesses\000legac=
y-cache-co... */
-	{ 127401 },
+	{ 128714 },
 	/* node-write-reference\000legacy cache\000Local memory write accesses\00=
0legacy-ca... */
-	{ 127491 },
+	{ 128804 },
 	/* node-write-refs\000legacy cache\000Local memory write accesses\000lega=
cy-cache-c... */
-	{ 127587 },
+	{ 128900 },
 	/* ref-cycles\000legacy hardware\000Total cycles; not affected by CPU fre=
quency sca... */
-	{ 128300 },
+	{ 129613 },
 	/* stalled-cycles-backend\000legacy hardware\000Stalled cycles during ret=
irement [T... */
-	{ 128731 },
+	{ 130044 },
 	/* stalled-cycles-frontend\000legacy hardware\000Stalled cycles during is=
sue [This ... */
-	{ 128884 },
+	{ 130197 },
 };
 static const struct compact_pmu_event pmu_events__common_software[] =3D {
 	/* alignment-faults\000software\000Number of kernel handled memory alignm=
ent faults... */
@@ -5199,9 +5231,9 @@ static const struct compact_pmu_event pmu_events__com=
mon_software[] =3D {
 	/* minor-faults\000software\000Number of minor page faults. Minor faults =
don't requ... */
 	{ 120392 },
 	/* page-faults\000software\000Number of page faults [This event is an ali=
as of faul... */
-	{ 128205 },
+	{ 129518 },
 	/* task-clock\000software\000Per-task high-resolution timer based event\0=
00config=3D1... */
-	{ 129581 },
+	{ 130894 },
 };
 static const struct compact_pmu_event pmu_events__common_tool[] =3D {
 	/* core_wide\000tool\0001 if not SMT, if SMT are events being gathered on=
 all SMT t... */
@@ -5262,28 +5294,60 @@ static const struct compact_pmu_event pmu_events__c=
ommon_tool[] =3D {
 	{ 120107 },
 	/* memory_uss\000tool\000Unique Set Size (USS) in bytes\000config=3D0x28\=
000\00000\00... */
 	{ 120193 },
+	/* net_rx_bytes\000tool\000System-wide network received bytes\000config=
=3D0x29\000\00... */
+	{ 120501 },
+	/* net_rx_compressed\000tool\000System-wide network received compressed p=
ackets\000... */
+	{ 120574 },
+	/* net_rx_drop\000tool\000System-wide network received dropped packets\00=
0config=3D0x... */
+	{ 120665 },
+	/* net_rx_errors\000tool\000System-wide network received errors\000config=
=3D0x2b\000\... */
+	{ 120747 },
+	/* net_rx_fifo\000tool\000System-wide network received fifo overruns\000c=
onfig=3D0x2d... */
+	{ 120822 },
+	/* net_rx_frame\000tool\000System-wide network received framing errors\00=
0config=3D0x... */
+	{ 120902 },
+	/* net_rx_multicast\000tool\000System-wide network received multicast pac=
kets\000co... */
+	{ 120984 },
+	/* net_rx_packets\000tool\000System-wide network received packets\000conf=
ig=3D0x2a\00... */
+	{ 121073 },
+	/* net_tx_bytes\000tool\000System-wide network transmitted bytes\000confi=
g=3D0x31\000... */
+	{ 121150 },
+	/* net_tx_carrier\000tool\000System-wide network transmitted carrier loss=
es\000conf... */
+	{ 121226 },
+	/* net_tx_colls\000tool\000System-wide network transmitted collisions\000=
config=3D0x3... */
+	{ 121313 },
+	/* net_tx_compressed\000tool\000System-wide network transmitted compresse=
d packets\... */
+	{ 121394 },
+	/* net_tx_drop\000tool\000System-wide network transmitted dropped packets=
\000config... */
+	{ 121488 },
+	/* net_tx_errors\000tool\000System-wide network transmitted errors\000con=
fig=3D0x33\0... */
+	{ 121573 },
+	/* net_tx_fifo\000tool\000System-wide network transmitted fifo overruns\0=
00config=3D0... */
+	{ 121651 },
+	/* net_tx_packets\000tool\000System-wide network transmitted packets\000c=
onfig=3D0x32... */
+	{ 121734 },
 	/* num_cores\000tool\000Number of cores. A core consists of 1 or more thr=
ead, with ... */
-	{ 127678 },
+	{ 128991 },
 	/* num_cpus\000tool\000Number of logical Linux CPUs. There may be multipl=
e such CPU... */
-	{ 127823 },
+	{ 129136 },
 	/* num_cpus_online\000tool\000Number of online logical Linux CPUs. There =
may be mul... */
-	{ 127926 },
+	{ 129239 },
 	/* num_dies\000tool\000Number of dies. Each die has 1 or more cores\000co=
nfig=3D8\000... */
-	{ 128043 },
+	{ 129356 },
 	/* num_packages\000tool\000Number of packages. Each package has 1 or more=
 die\000co... */
-	{ 128119 },
+	{ 129432 },
 	/* slots\000tool\000Number of functional units that in parallel can execu=
te parts o... */
-	{ 128514 },
+	{ 129827 },
 	/* smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading=
) is enabl... */
-	{ 128624 },
+	{ 129937 },
 	/* system_time\000tool\000System/kernel time in nanoseconds\000config=3D3=
\000\00000\0... */
-	{ 129330 },
+	{ 130643 },
 	/* system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) incre=
ases per s... */
-	{ 129398 },
+	{ 130711 },
 	/* target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes=
\000config... */
-	{ 129497 },
+	{ 130810 },
 	/* user_time\000tool\000User (non-kernel) time in nanoseconds\000config=
=3D2\000\00000... */
-	{ 130106 },
+	{ 131419 },
=20
 };
=20
@@ -5307,39 +5371,39 @@ static const struct pmu_table_entry pmu_events__com=
mon[] =3D {
=20
 static const struct compact_pmu_event pmu_metrics__common_default_core[] =
=3D {
 	/* CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clo=
ck@ if #targ... */
-	{ 130199 },
+	{ 131512 },
 	/* backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-=
cycles if ... */
-	{ 131229 },
+	{ 132542 },
 	/* branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name=
\\=3Dcpu\\-c... */
-	{ 131403 },
+	{ 132716 },
 	/* branch_miss_rate\000Default\000branch\\-misses / branches\000branch_mi=
ss_rate > ... */
-	{ 131583 },
+	{ 132896 },
 	/* cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcon=
text\\-switc... */
-	{ 131759 },
+	{ 133072 },
 	/* cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,=
name\\=3Dcpu... */
-	{ 131992 },
+	{ 133305 },
 	/* dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000d=
tlb_miss_r... */
-	{ 132233 },
+	{ 133546 },
 	/* frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\=
\-cycles i... */
-	{ 132339 },
+	{ 133652 },
 	/* insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_c=
ycle < 1\0... */
-	{ 132601 },
+	{ 133914 },
 	/* itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000i=
tlb_miss_r... */
-	{ 132714 },
+	{ 134027 },
 	/* l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses /=
 L1\\-dcac... */
-	{ 132820 },
+	{ 134133 },
 	/* l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache=
\\-loads\0... */
-	{ 132968 },
+	{ 134281 },
 	/* l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache=
\\-loads\0... */
-	{ 133084 },
+	{ 134397 },
 	/* llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_=
miss_rate ... */
-	{ 133199 },
+	{ 134512 },
 	/* migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=
=3Dcpu\\-mig... */
-	{ 133300 },
+	{ 134613 },
 	/* page_faults_per_second\000Default\000software@page\\-faults\\,name\\=
=3Dpage\\-faul... */
-	{ 133560 },
+	{ 134873 },
 	/* stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-f=
rontend, s... */
-	{ 133791 },
+	{ 135104 },
=20
 };
=20
@@ -5363,15 +5427,15 @@ static const struct compact_pmu_event pmu_events__t=
est_soc_cpu_default_core[] =3D
 	/* l3_cache_rd\000cache\000L3 cache access, read\000event=3D0x40\000\0000=
0\000\000\00... */
 	{ 110272 },
 	/* segment_reg_loads.any\000other\000Number of segment register loads\000=
event=3D6,pe... */
-	{ 128412 },
+	{ 129725 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_d=
drc[] =3D {
 	/* uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=
=3D2\000\00000... */
-	{ 129823 },
+	{ 131136 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_l=
3c[] =3D {
 	/* uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7=
\000\00000\0... */
-	{ 129893 },
+	{ 131206 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_cbox=
[] =3D {
 	/* event-hyphen\000uncore\000UNC_CBO_HYPHEN\000event=3D0xe0\000\00000\000=
\000\000\000... */
@@ -5379,15 +5443,15 @@ static const struct compact_pmu_event pmu_events__t=
est_soc_cpu_uncore_cbox[] =3D {
 	/* event-two-hyph\000uncore\000UNC_CBO_TWO_HYPH\000event=3D0xc0\000\00000=
\000\000\000... */
 	{ 37126 },
 	/* unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop re=
sulted fro... */
-	{ 129669 },
+	{ 130982 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc[=
] =3D {
 	/* uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\00=
0\00000\000\... */
-	{ 129961 },
+	{ 131274 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc_=
free_running[] =3D {
 	/* uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000=
event=3D0x12... */
-	{ 130026 },
+	{ 131339 },
=20
 };
=20
@@ -5426,35 +5490,35 @@ static const struct pmu_table_entry pmu_events__tes=
t_soc_cpu[] =3D {
=20
 static const struct compact_pmu_event pmu_metrics__test_soc_cpu_default_co=
re[] =3D {
 	/* CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000 */
-	{ 130176 },
+	{ 131489 },
 	/* DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\0=
00\000\000... */
-	{ 130385 },
+	{ 131698 },
 	/* DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hi=
t + l2_rqs... */
-	{ 130450 },
+	{ 131763 },
 	/* DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.d=
emand_data... */
-	{ 130545 },
+	{ 131858 },
 	/* DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\0=
00\000\000... */
-	{ 130680 },
+	{ 131993 },
 	/* DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000=
\000\000\0... */
-	{ 130749 },
+	{ 132062 },
 	/* Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_=
unhalted.t... */
-	{ 130820 },
+	{ 132133 },
 	/* IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\00=
0\000\000\... */
-	{ 130987 },
+	{ 132300 },
 	/* L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\00=
0\000\000\... */
-	{ 131051 },
+	{ 132364 },
 	/* M1\000\000ipc + M2\000\000\000\000\000\000\000\000000 */
-	{ 131123 },
+	{ 132436 },
 	/* M2\000\000ipc + M1\000\000\000\000\000\000\000\000000 */
-	{ 131146 },
+	{ 132459 },
 	/* M3\000\0001 / M3\000\000\000\000\000\000\000\000000 */
-	{ 131169 },
+	{ 132482 },
 	/* cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\00=
0\000\000\... */
-	{ 131687 },
+	{ 133000 },
 	/* dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000=
\000\000\0... */
-	{ 132168 },
+	{ 133481 },
 	/* icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\=
000\000\00... */
-	{ 132533 },
+	{ 133846 },
=20
 };
=20
@@ -5468,15 +5532,15 @@ static const struct pmu_table_entry pmu_metrics__te=
st_soc_cpu[] =3D {
=20
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ccn_pmu[] =3D {
 	/* sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=
=3D0x2c\0000x0... */
-	{ 129034 },
+	{ 130347 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
cmn_pmu[] =3D {
 	/* sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in f=
irst looku... */
-	{ 129111 },
+	{ 130424 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ddr_pmu[] =3D {
 	/* sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=
=3D0x2b\000v8... */
-	{ 129254 },
+	{ 130567 },
=20
 };
=20
@@ -5505,8 +5569,8 @@ struct pmu_metricgroup_entry {
 };
=20
 static const struct pmu_metricgroup_entry pmu_metricgroups__test_soc_cpu[]=
 =3D {
-	{ 132518, 131190 }, /* group1\000 =3D> Test metricgroup 1\000 */
-	{ 132525, 131209 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
+	{ 133831, 132503 }, /* group1\000 =3D> Test metricgroup 1\000 */
+	{ 133838, 132522 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
 };
=20
 /* Struct used to make the PMU event table implementation opaque to caller=
s. */
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..4ae91b61fc19 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -69,6 +69,7 @@
 #include "string2.h"
 #include "target.h"
 #include "thread_map.h"
+#include "tool_pmu.h"
 #include "units.h"
 #include "util.h"
=20
@@ -748,14 +749,28 @@ static int evsel__strcmp(struct evsel *pos, char *evs=
el_name)
 	return !evsel__name_is(pos, evsel_name);
 }
=20
+static bool evsel__is_orphaned_tool_member(struct evsel *evsel)
+{
+	struct evsel *leader =3D evsel__leader(evsel);
+
+	return evsel__is_tool(evsel) && !evsel__is_group_leader(evsel) &&
+	       (!leader || !leader->core.fd);
+}
+
+static bool evsel__should_toggle_directly(struct evsel *evsel)
+{
+	if (!evsel->core.fd)
+		return false;
+	return evsel__is_group_leader(evsel) || evsel->merged_hybrid_group ||
+	       evsel__is_orphaned_tool_member(evsel);
+}
+
 static bool evlist__is_enabled(struct evlist *evlist)
 {
 	struct evsel *pos;
=20
 	evlist__for_each_entry(evlist, pos) {
-		if (!pos->core.fd)
-			continue;
-		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
+		if (!evsel__should_toggle_directly(pos))
 			continue;
 		/* If at least one event is enabled, evlist is enabled. */
 		if (!pos->disabled)
@@ -776,12 +791,13 @@ static void __evlist__disable(struct evlist *evlist, =
char *evsel_name, bool excl
 		evlist__for_each_cpu(evlist_cpu_itr, evlist) {
 			pos =3D evlist_cpu_itr.evsel;
 			match =3D !evsel__strcmp(pos, evsel_name);
-			if (!match && pos->merged_hybrid_group && evsel__leader(pos))
+			if (!match && (pos->merged_hybrid_group ||
+				       evsel__is_orphaned_tool_member(pos)) &&
+			    evsel__leader(pos))
 				match =3D !evsel__strcmp(evsel__leader(pos), evsel_name);
 			if (!match)
 				continue;
-			if (pos->disabled || (!evsel__is_group_leader(pos) &&
-					      !pos->merged_hybrid_group) || !pos->core.fd)
+			if (pos->disabled || !evsel__should_toggle_directly(pos))
 				continue;
 			if (excl_dummy && evsel__is_dummy_event(pos))
 				continue;
@@ -797,11 +813,13 @@ static void __evlist__disable(struct evlist *evlist, =
char *evsel_name, bool excl
=20
 	evlist__for_each_entry(evlist, pos) {
 		match =3D !evsel__strcmp(pos, evsel_name);
-		if (!match && pos->merged_hybrid_group && evsel__leader(pos))
+		if (!match && (pos->merged_hybrid_group ||
+			       evsel__is_orphaned_tool_member(pos)) &&
+		    evsel__leader(pos))
 			match =3D !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos-=
>core.fd)
+		if (!evsel__should_toggle_directly(pos))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
@@ -842,11 +860,13 @@ static void __evlist__enable(struct evlist *evlist, c=
har *evsel_name, bool excl_
 	evlist__for_each_cpu(evlist_cpu_itr, evlist) {
 		pos =3D evlist_cpu_itr.evsel;
 		match =3D !evsel__strcmp(pos, evsel_name);
-		if (!match && pos->merged_hybrid_group && evsel__leader(pos))
+		if (!match && (pos->merged_hybrid_group ||
+			       evsel__is_orphaned_tool_member(pos)) &&
+		    evsel__leader(pos))
 			match =3D !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos-=
>core.fd)
+		if (!evsel__should_toggle_directly(pos))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
@@ -854,11 +874,13 @@ static void __evlist__enable(struct evlist *evlist, c=
har *evsel_name, bool excl_
 	}
 	evlist__for_each_entry(evlist, pos) {
 		match =3D !evsel__strcmp(pos, evsel_name);
-		if (!match && pos->merged_hybrid_group && evsel__leader(pos))
+		if (!match && (pos->merged_hybrid_group ||
+			       evsel__is_orphaned_tool_member(pos)) &&
+		    evsel__leader(pos))
 			match =3D !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos-=
>core.fd)
+		if (!evsel__should_toggle_directly(pos))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index be22fc131015..66286fcafe6b 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -39,6 +39,7 @@
 #include <api/fs/fs.h>
 #include <api/fs/tracing_path.h>
 #include <byteswap.h>
+#include <internal/cpumap.h>
 #include <internal/lib.h>
 #include <internal/threadmap.h>
 #include <internal/xyarray.h>
@@ -1899,6 +1900,74 @@ int evsel__append_addr_filter(struct evsel *evsel, c=
onst char *filter)
 	return evsel__append_filter(evsel, "%s,%s", filter);
 }
=20
+static int evsel__group_member_cpu_action(struct evsel *leader, struct evs=
el *member,
+					  int cpu_map_idx, bool enable)
+{
+	struct perf_cpu cpu;
+	int m_idx, err =3D 0;
+
+	if (leader->core.cpus =3D=3D member->core.cpus)
+		return enable ? evsel__enable_cpu(member, cpu_map_idx)
+			      : evsel__disable_cpu(member, cpu_map_idx);
+
+	if (member->core.reads_only_on_cpu_idx0) {
+		if (cpu_map_idx =3D=3D 0 && perf_cpu_map__nr(member->core.cpus) > 0)
+			return enable ? evsel__enable_cpu(member, 0)
+				      : evsel__disable_cpu(member, 0);
+		return 0;
+	}
+
+	if (leader->core.reads_only_on_cpu_idx0) {
+		if (cpu_map_idx =3D=3D 0) {
+			int nr =3D perf_cpu_map__nr(member->core.cpus);
+
+			for (m_idx =3D 0; m_idx < nr; m_idx++) {
+				err =3D enable ? evsel__enable_cpu(member, m_idx)
+					     : evsel__disable_cpu(member, m_idx);
+				if (err)
+					return err;
+			}
+		}
+		return 0;
+	}
+
+	cpu =3D perf_cpu_map__cpu(leader->core.cpus, cpu_map_idx);
+	if (!perf_cpu_map__is_empty(member->core.cpus) && cpu_map_idx >=3D 0 &&
+	    (unsigned int)cpu_map_idx < perf_cpu_map__nr(member->core.cpus) &&
+	    perf_cpu_map__cpu(member->core.cpus, cpu_map_idx).cpu =3D=3D cpu.cpu)
+		m_idx =3D cpu_map_idx;
+	else
+		m_idx =3D perf_cpu_map__idx(member->core.cpus, cpu);
+	if (m_idx >=3D 0) {
+		err =3D enable ? evsel__enable_cpu(member, m_idx)
+			     : evsel__disable_cpu(member, m_idx);
+		if (err)
+			return err;
+	}
+
+	/*
+	 * When the leader covers only a subset of the member's CPUs (e.g.
+	 * hybrid or uncore leader with a system-wide tool event member),
+	 * also act on member CPUs outside the leader's map once on idx 0.
+	 */
+	if (cpu_map_idx =3D=3D 0 &&
+	    !perf_cpu_map__is_subset(leader->core.cpus, member->core.cpus)) {
+		int nr =3D perf_cpu_map__nr(member->core.cpus);
+
+		for (m_idx =3D 0; m_idx < nr; m_idx++) {
+			struct perf_cpu m_cpu =3D perf_cpu_map__cpu(member->core.cpus, m_idx);
+
+			if (perf_cpu_map__idx(leader->core.cpus, m_cpu) >=3D 0)
+				continue;
+			err =3D enable ? evsel__enable_cpu(member, m_idx)
+				     : evsel__disable_cpu(member, m_idx);
+			if (err)
+				return err;
+		}
+	}
+	return 0;
+}
+
 /* Caller has to clear disabled after going through all CPUs. */
 int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
@@ -1922,7 +1991,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_ma=
p_idx)
 				 * group leader. We must manually enable them in
 				 * userspace.
 				 */
-				int mem_err =3D evsel__enable_cpu(member, cpu_map_idx);
+				int mem_err =3D evsel__group_member_cpu_action(evsel, member,
+									     cpu_map_idx, true);
=20
 				if (mem_err)
 					return mem_err;
@@ -1991,7 +2061,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_m=
ap_idx)
 				 * kernel when disabling the group leader. We must
 				 * manually disable them in userspace.
 				 */
-				int mem_err =3D evsel__disable_cpu(member, cpu_map_idx);
+				int mem_err =3D evsel__group_member_cpu_action(evsel, member,
+									     cpu_map_idx, false);
=20
 				if (mem_err)
 					return mem_err;
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index e91358a02208..d802d79dd469 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -207,6 +207,7 @@ struct evsel {
 		struct {
 			struct xyarray *start_times;
 			struct xyarray *accumulated_times;
+			bool synced_disabled;
 		} process_time;
 		/* Snapshot captured on disable for memory tool events. */
 		struct {
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index a026d243fa06..c2e73b379f2b 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -32,6 +32,8 @@
 #define INVALID_START_TIME ~0ULL
 #define NR_MEMORY_EVENTS \
 	(TOOL_PMU__EVENT_MEMORY_USS - TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES + 1)
+#define NR_NET_EVENTS \
+	(TOOL_PMU__EVENT_NET_TX_COMPRESSED - TOOL_PMU__EVENT_NET_RX_BYTES + 1)
=20
 static const char *const tool_pmu__event_names[TOOL_PMU__EVENT_MAX] =3D {
 	NULL,
@@ -75,6 +77,22 @@ static const char *const tool_pmu__event_names[TOOL_PMU_=
_EVENT_MAX] =3D {
 	"memory_swap_pss",
 	"memory_text",
 	"memory_uss",
+	"net_rx_bytes",
+	"net_rx_packets",
+	"net_rx_errors",
+	"net_rx_drop",
+	"net_rx_fifo",
+	"net_rx_frame",
+	"net_rx_compressed",
+	"net_rx_multicast",
+	"net_tx_bytes",
+	"net_tx_packets",
+	"net_tx_errors",
+	"net_tx_drop",
+	"net_tx_fifo",
+	"net_tx_colls",
+	"net_tx_carrier",
+	"net_tx_compressed",
 };
=20
 bool tool_pmu__skip_event(const char *name __maybe_unused)
@@ -540,22 +558,141 @@ void evsel__tool_pmu_reset_memory_summary(struct evs=
el *evsel)
 	}
 }
=20
+static bool tool_pmu__is_net_event(enum tool_pmu_event ev)
+{
+	return ev >=3D TOOL_PMU__EVENT_NET_RX_BYTES &&
+	       ev <=3D TOOL_PMU__EVENT_NET_TX_COMPRESSED;
+}
+
+static int tool_pmu__net_event_idx(enum tool_pmu_event ev)
+{
+	return ev - TOOL_PMU__EVENT_NET_RX_BYTES;
+}
+
+static bool tool_pmu__has_start_times(enum tool_pmu_event ev)
+{
+	return ev =3D=3D TOOL_PMU__EVENT_USER_TIME ||
+	       ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME ||
+	       tool_pmu__is_net_event(ev);
+}
+
+static int read_net_dev_col(struct io *io, __u64 *val, int *term)
+{
+	int ch;
+
+	do {
+		ch =3D io__get_char(io);
+		if ((ch =3D=3D -1 && io->eof) || ch =3D=3D '\n') {
+			*term =3D ch;
+			return -EINVAL;
+		}
+	} while (ch =3D=3D ' ' || ch =3D=3D '\t');
+
+	if (ch < '0' || ch > '9') {
+		*term =3D ch;
+		return -EINVAL;
+	}
+
+	*val =3D ch - '0';
+	while (true) {
+		ch =3D io__get_char(io);
+		if (ch >=3D '0' && ch <=3D '9') {
+			*val =3D (*val * 10) + (ch - '0');
+		} else {
+			*term =3D ch;
+			return 0;
+		}
+	}
+}
+
+static int read_net_dev_all(int fd, __u64 vals[NR_NET_EVENTS])
+{
+	struct io io;
+	char buf[4096];
+
+	memset(vals, 0, sizeof(__u64) * NR_NET_EVENTS);
+	io__init(&io, fd, buf, sizeof(buf));
+	lseek(fd, 0, SEEK_SET);
+
+	/*
+	 * Drop two header lines:
+	 * Inter-|   Receive                                                |  Tr=
ansmit
+	 *  face |bytes    packets errs drop fifo frame compressed multicast|byte=
s ...
+	 */
+	if (!read_until_char(&io, '\n'))
+		return -EINVAL;
+	if (!read_until_char(&io, '\n'))
+		return -EINVAL;
+
+	while (true) {
+		int ch =3D io__get_char(&io);
+		int i, term =3D 0;
+		__u64 v;
+
+		if (ch =3D=3D -1 && io.eof)
+			break;
+		while (ch =3D=3D ' ' || ch =3D=3D '\t')
+			ch =3D io__get_char(&io);
+		if (ch =3D=3D -1 && io.eof)
+			break;
+		while (ch !=3D ':' && !(ch =3D=3D -1 && io.eof) && ch !=3D '\n')
+			ch =3D io__get_char(&io);
+		if (ch !=3D ':') {
+			if (ch =3D=3D '\n')
+				continue;
+			if (ch =3D=3D -1 && io.eof)
+				break;
+			read_until_char(&io, '\n');
+			continue;
+		}
+		for (i =3D 0; i < NR_NET_EVENTS; i++) {
+			if (read_net_dev_col(&io, &v, &term))
+				break;
+			if (vals[i] > UINT64_MAX - v)
+				vals[i] =3D UINT64_MAX;
+			else
+				vals[i] +=3D v;
+			if (term =3D=3D '\n' || (term =3D=3D -1 && io.eof))
+				break;
+		}
+		if (term !=3D '\n' && !(term =3D=3D -1 && io.eof))
+			read_until_char(&io, '\n');
+		if (term =3D=3D -1 && io.eof)
+			break;
+	}
+	return 0;
+}
+
 int evsel__tool_pmu_prepare_open(struct evsel *evsel,
 				 struct perf_cpu_map *cpus,
 				 int nthreads)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
=20
-	if (ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME || ev =3D=3D TOOL_PMU__EVENT_US=
ER_TIME) {
+	if (tool_pmu__has_start_times(ev)) {
+		int nr_cpus =3D perf_cpu_map__nr(cpus);
+
+		if (evsel->process_time.start_times &&
+		    (xyarray__max_x(evsel->process_time.start_times) < nr_cpus ||
+		     xyarray__max_y(evsel->process_time.start_times) < nthreads)) {
+			xyarray__delete(evsel->process_time.start_times);
+			evsel->process_time.start_times =3D NULL;
+		}
 		if (!evsel->process_time.start_times) {
 			evsel->process_time.start_times =3D
-				xyarray__new(perf_cpu_map__nr(cpus), nthreads, sizeof(__u64));
+				xyarray__new(nr_cpus, nthreads, sizeof(__u64));
 			if (!evsel->process_time.start_times)
 				return -ENOMEM;
 		}
+		if (evsel->process_time.accumulated_times &&
+		    (xyarray__max_x(evsel->process_time.accumulated_times) < nr_cpus ||
+		     xyarray__max_y(evsel->process_time.accumulated_times) < nthreads)) =
{
+			xyarray__delete(evsel->process_time.accumulated_times);
+			evsel->process_time.accumulated_times =3D NULL;
+		}
 		if (!evsel->process_time.accumulated_times) {
 			evsel->process_time.accumulated_times =3D
-				xyarray__new(perf_cpu_map__nr(cpus), nthreads, sizeof(__u64));
+				xyarray__new(nr_cpus, nthreads, sizeof(__u64));
 			if (!evsel->process_time.accumulated_times)
 				return -ENOMEM;
 		}
@@ -581,7 +718,8 @@ static int tool_pmu__read_stat(struct evsel *evsel, int=
 cpu_map_idx, int thread,
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
 	bool system =3D ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME;
-	int fd =3D FD(evsel, cpu_map_idx, thread);
+	int *fd_ptr =3D evsel->core.fd ? xyarray__entry(evsel->core.fd, cpu_map_i=
dx, thread) : NULL;
+	int fd =3D fd_ptr ? *fd_ptr : -1;
 	int err =3D 0;
=20
 	if (fd < 0) {
@@ -589,6 +727,20 @@ static int tool_pmu__read_stat(struct evsel *evsel, in=
t cpu_map_idx, int thread,
 		return 0;
 	}
=20
+	if (tool_pmu__is_net_event(ev)) {
+		__u64 vals[NR_NET_EVENTS];
+
+		if (cpu_map_idx !=3D 0 || thread !=3D 0) {
+			*val =3D 0;
+			return 0;
+		}
+		err =3D read_net_dev_all(fd, vals);
+		if (err)
+			return err;
+		*val =3D vals[tool_pmu__net_event_idx(ev)];
+		return 0;
+	}
+
 	lseek(fd, 0, SEEK_SET);
 	if (evsel->pid_stat) {
 		if (cpu_map_idx =3D=3D 0)
@@ -923,6 +1075,13 @@ void evsel__tool_pmu_remove_thread_fd(struct evsel *e=
vsel, int nr_cpus,
 	}
 }
=20
+static bool tool_pmu__is_initially_disabled(const struct evsel *evsel)
+{
+	const struct evsel *leader =3D evsel__leader(evsel);
+
+	return evsel->core.attr.disabled || (leader && leader->core.attr.disabled=
);
+}
+
 static int evsel__tool_pmu_open_one(struct evsel *evsel, enum tool_pmu_eve=
nt ev,
 				    int pid, int idx, int thread,
 				    struct perf_thread_map *threads,
@@ -931,39 +1090,52 @@ static int evsel__tool_pmu_open_one(struct evsel *ev=
sel, enum tool_pmu_event ev,
 	if (evsel->core.attr.sample_period) /* no sampling */
 		return -EINVAL;
=20
-	if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SYST=
EM_TIME) {
+	if (tool_pmu__has_start_times(ev)) {
 		const char *procfs =3D procfs__mountpoint();
 		__u64 *start_time =3D NULL;
 		__u64 *accumulated_time =3D NULL;
 		char buf[PATH_MAX];
-		int fd, err;
+		int fd =3D -1, err;
=20
 		if (!procfs)
 			return -ENOENT;
-		if (pid > -1) {
-			snprintf(buf, sizeof(buf), "%s/%d/stat", procfs, pid);
-			evsel->pid_stat =3D true;
+		if (tool_pmu__is_net_event(ev)) {
+			if (pid > -1 || evsel->cgrp)
+				return -EINVAL;
+			if (idx =3D=3D 0 && thread =3D=3D 0) {
+				snprintf(buf, sizeof(buf), "%s/net/dev", procfs);
+				fd =3D open(buf, O_RDONLY | O_CLOEXEC);
+				if (fd < 0)
+					return -errno;
+			}
 		} else {
-			snprintf(buf, sizeof(buf), "%s/stat", procfs);
+			if (pid > -1) {
+				snprintf(buf, sizeof(buf), "%s/%d/stat", procfs, pid);
+				evsel->pid_stat =3D true;
+			} else {
+				snprintf(buf, sizeof(buf), "%s/stat", procfs);
+			}
+			fd =3D open(buf, O_RDONLY | O_CLOEXEC);
+			if (fd < 0)
+				return -errno;
 		}
-		fd =3D open(buf, O_RDONLY | O_CLOEXEC);
 		FD(evsel, idx, thread) =3D fd;
-		if (fd < 0)
-			return -errno;
-
 		start_time =3D xyarray__entry(evsel->process_time.start_times, idx, thre=
ad);
 		accumulated_time =3D xyarray__entry(evsel->process_time.accumulated_time=
s,
 						  idx, thread);
 		*accumulated_time =3D 0;
=20
-		if (evsel->core.attr.disabled) {
+		if (tool_pmu__is_initially_disabled(evsel)) {
 			evsel->disabled =3D true;
+			evsel->process_time.synced_disabled =3D true;
 			*start_time =3D INVALID_START_TIME;
 		} else {
 			evsel->disabled =3D false;
+			evsel->process_time.synced_disabled =3D false;
 			err =3D tool_pmu__read_stat(evsel, idx, thread, start_time);
 			if (err) {
-				close(fd);
+				if (fd >=3D 0)
+					close(fd);
 				FD(evsel, idx, thread) =3D -1;
 				return err;
 			}
@@ -974,7 +1146,7 @@ static int evsel__tool_pmu_open_one(struct evsel *evse=
l, enum tool_pmu_event ev,
 		if (evsel->cgrp)
 			return -EINVAL;
=20
-		evsel->disabled =3D evsel->core.attr.disabled;
+		evsel->disabled =3D tool_pmu__is_initially_disabled(evsel);
 		if (idx =3D=3D 0 && evsel->memory_stat.snapshots &&
 		    thread < xyarray__max_y(evsel->memory_stat.snapshots)) {
 			struct tool_pmu_memory_snapshot *snap =3D
@@ -1038,7 +1210,7 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 			return -EINVAL;
 		}
 		evsel->duration_time.accumulated_time =3D 0;
-		if (evsel->core.attr.disabled) {
+		if (tool_pmu__is_initially_disabled(evsel)) {
 			evsel->disabled =3D true;
 			evsel->duration_time.start_time =3D INVALID_START_TIME;
 		} else {
@@ -1275,6 +1447,22 @@ bool tool_pmu__read_event(enum tool_pmu_event ev,
 	case TOOL_PMU__EVENT_MEMORY_LOCKED:
 	case TOOL_PMU__EVENT_MEMORY_DATA:
 	case TOOL_PMU__EVENT_MEMORY_TEXT:
+	case TOOL_PMU__EVENT_NET_RX_BYTES:
+	case TOOL_PMU__EVENT_NET_RX_PACKETS:
+	case TOOL_PMU__EVENT_NET_RX_ERRORS:
+	case TOOL_PMU__EVENT_NET_RX_DROP:
+	case TOOL_PMU__EVENT_NET_RX_FIFO:
+	case TOOL_PMU__EVENT_NET_RX_FRAME:
+	case TOOL_PMU__EVENT_NET_RX_COMPRESSED:
+	case TOOL_PMU__EVENT_NET_RX_MULTICAST:
+	case TOOL_PMU__EVENT_NET_TX_BYTES:
+	case TOOL_PMU__EVENT_NET_TX_PACKETS:
+	case TOOL_PMU__EVENT_NET_TX_ERRORS:
+	case TOOL_PMU__EVENT_NET_TX_DROP:
+	case TOOL_PMU__EVENT_NET_TX_FIFO:
+	case TOOL_PMU__EVENT_NET_TX_COLLS:
+	case TOOL_PMU__EVENT_NET_TX_CARRIER:
+	case TOOL_PMU__EVENT_NET_TX_COMPRESSED:
 	case TOOL_PMU__EVENT_NONE:
 	case TOOL_PMU__EVENT_DURATION_TIME:
 	case TOOL_PMU__EVENT_USER_TIME:
@@ -1480,6 +1668,90 @@ static void tool_pmu__memory_load_group(struct evsel=
 *evsel, int cpu_map_idx,
 	}
 }
=20
+static bool tool_pmu__net_events_compatible(struct evsel *evsel,
+					    struct evsel *member,
+					    const struct stat *evsel_st)
+{
+	struct stat m_st;
+	int m_fd;
+
+	if (member =3D=3D evsel || !evsel__is_tool(member) ||
+	    !tool_pmu__is_net_event(evsel__tool_event(member)) ||
+	    !member->core.fd || !evsel_st ||
+	    xyarray__max_x(member->core.fd) <=3D 0 ||
+	    xyarray__max_y(member->core.fd) <=3D 0)
+		return false;
+
+	m_fd =3D FD(member, 0, 0);
+	if (m_fd < 0 || fstat(m_fd, &m_st) < 0)
+		return false;
+
+	return m_st.st_dev =3D=3D evsel_st->st_dev &&
+	       m_st.st_ino =3D=3D evsel_st->st_ino;
+}
+
+static void tool_pmu__net_load_group(struct evsel *evsel, int fd,
+				     const __u64 vals[NR_NET_EVENTS])
+{
+	struct evsel *leader =3D evsel__leader(evsel);
+	struct evsel *member;
+	struct stat st;
+	bool seen_self =3D false;
+
+	if (!(evsel->core.attr.read_format & PERF_FORMAT_GROUP) ||
+	    !leader || !leader->evlist || leader->core.nr_members <=3D 1 ||
+	    fstat(fd, &st) < 0)
+		return;
+
+	for_each_group_evsel(member, leader) {
+		struct perf_counts_values *m_count, *m_old_count =3D NULL;
+		__u64 *m_acc, *m_start, cur_val;
+
+		if (!seen_self) {
+			if (member =3D=3D evsel)
+				seen_self =3D true;
+			continue;
+		}
+
+		if (member->disabled ||
+		    !tool_pmu__net_events_compatible(evsel, member, &st))
+			continue;
+
+		if (!member->counts ||
+		    xyarray__max_x(member->counts->values) <=3D 0 ||
+		    xyarray__max_y(member->counts->values) <=3D 0 ||
+		    perf_counts__is_loaded(member->counts, 0, 0))
+			continue;
+
+		if (!member->process_time.accumulated_times ||
+		    xyarray__max_x(member->process_time.accumulated_times) <=3D 0 ||
+		    xyarray__max_y(member->process_time.accumulated_times) <=3D 0)
+			continue;
+
+		m_acc =3D xyarray__entry(member->process_time.accumulated_times, 0, 0);
+		m_start =3D (member->process_time.start_times &&
+			   xyarray__max_x(member->process_time.start_times) > 0 &&
+			   xyarray__max_y(member->process_time.start_times) > 0) ?
+			xyarray__entry(member->process_time.start_times, 0, 0) : NULL;
+		cur_val =3D vals[tool_pmu__net_event_idx(evsel__tool_event(member))];
+
+		if (m_start) {
+			if (*m_start !=3D INVALID_START_TIME && cur_val >=3D *m_start)
+				*m_acc +=3D cur_val - *m_start;
+			*m_start =3D cur_val;
+		}
+
+		m_count =3D perf_counts(member->counts, 0, 0);
+		if (member->prev_raw_counts &&
+		    xyarray__max_x(member->prev_raw_counts->values) > 0 &&
+		    xyarray__max_y(member->prev_raw_counts->values) > 0)
+			m_old_count =3D perf_counts(member->prev_raw_counts, 0, 0);
+
+		perf_counts__update(m_count, m_old_count, /*raw=3D*/true, *m_acc);
+		perf_counts__set_loaded(member->counts, 0, 0, true);
+	}
+}
+
 int evsel__tool_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
@@ -1508,7 +1780,58 @@ int evsel__tool_pmu_enable_cpu(struct evsel *evsel, =
int cpu_map_idx)
 		return 0;
 	}
=20
-	if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SYST=
EM_TIME) {
+	if (tool_pmu__is_net_event(ev)) {
+		struct evsel *leader =3D evsel__leader(evsel);
+		__u64 vals[NR_NET_EVENTS];
+		__u64 *start_time;
+		struct stat st;
+		int fd, err;
+
+		if (cpu_map_idx !=3D 0 || !evsel->process_time.start_times ||
+		    xyarray__max_x(evsel->process_time.start_times) <=3D 0 ||
+		    xyarray__max_y(evsel->process_time.start_times) <=3D 0 ||
+		    !evsel->process_time.synced_disabled)
+			return 0;
+
+		fd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+		      xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+		if (fd < 0)
+			return 0;
+
+		err =3D read_net_dev_all(fd, vals);
+		start_time =3D xyarray__entry(evsel->process_time.start_times, 0, 0);
+		*start_time =3D err ? INVALID_START_TIME : vals[tool_pmu__net_event_idx(=
ev)];
+		evsel->process_time.synced_disabled =3D false;
+
+		if (leader && leader->evlist && leader->core.fd &&
+		    leader->core.nr_members > 1 && fstat(fd, &st) =3D=3D 0) {
+			struct evsel *member;
+
+			for_each_group_evsel(member, leader) {
+				__u64 *m_start;
+
+				if (!member->disabled ||
+				    !tool_pmu__net_events_compatible(evsel, member, &st) ||
+				    !member->process_time.synced_disabled ||
+				    !member->process_time.start_times ||
+				    xyarray__max_x(member->process_time.start_times) <=3D 0 ||
+				    xyarray__max_y(member->process_time.start_times) <=3D 0)
+					continue;
+
+				m_start =3D xyarray__entry(member->process_time.start_times, 0, 0);
+				*m_start =3D err ? INVALID_START_TIME
+					       : vals[tool_pmu__net_event_idx(
+							evsel__tool_event(member))];
+				member->process_time.synced_disabled =3D false;
+			}
+		}
+		return 0;
+	}
+
+	if (tool_pmu__has_start_times(ev)) {
+		if (!evsel->process_time.start_times || cpu_map_idx < 0 ||
+		    cpu_map_idx >=3D xyarray__max_x(evsel->process_time.start_times))
+			return 0;
 		nthreads =3D xyarray__max_y(evsel->process_time.start_times);
 		for (thread =3D 0; thread < nthreads; thread++) {
 			__u64 *start_time =3D xyarray__entry(evsel->process_time.start_times,
@@ -1604,7 +1927,8 @@ int evsel__tool_pmu_disable_cpu(struct evsel *evsel, =
int cpu_map_idx)
=20
 			tool_pmu__memory_store_snapshot(snap, ret, vals, present_mask, idx);
=20
-			if (leader && leader->evlist && leader->core.nr_members > 1) {
+			if (leader && leader->evlist && leader->core.fd &&
+			    leader->core.nr_members > 1) {
 				struct evsel *member;
 				struct stat st;
 				const struct stat *evsel_st =3D NULL;
@@ -1642,7 +1966,79 @@ int evsel__tool_pmu_disable_cpu(struct evsel *evsel,=
 int cpu_map_idx)
 		return 0;
 	}
=20
-	if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SYST=
EM_TIME) {
+	if (tool_pmu__is_net_event(ev)) {
+		struct evsel *leader =3D evsel__leader(evsel);
+		__u64 vals[NR_NET_EVENTS];
+		__u64 *start_time, *accumulated_time;
+		struct stat st;
+		int fd, err;
+
+		if (cpu_map_idx !=3D 0 || !evsel->process_time.start_times ||
+		    !evsel->process_time.accumulated_times ||
+		    xyarray__max_x(evsel->process_time.start_times) <=3D 0 ||
+		    xyarray__max_y(evsel->process_time.start_times) <=3D 0 ||
+		    xyarray__max_x(evsel->process_time.accumulated_times) <=3D 0 ||
+		    xyarray__max_y(evsel->process_time.accumulated_times) <=3D 0 ||
+		    evsel->process_time.synced_disabled)
+			return 0;
+
+		fd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+		      xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+		if (fd < 0)
+			return 0;
+
+		err =3D read_net_dev_all(fd, vals);
+		start_time =3D xyarray__entry(evsel->process_time.start_times, 0, 0);
+		accumulated_time =3D xyarray__entry(evsel->process_time.accumulated_time=
s, 0, 0);
+		if (!err && *start_time !=3D INVALID_START_TIME) {
+			__u64 val =3D vals[tool_pmu__net_event_idx(ev)];
+
+			if (val >=3D *start_time)
+				*accumulated_time +=3D val - *start_time;
+		}
+		*start_time =3D INVALID_START_TIME;
+		evsel->process_time.synced_disabled =3D true;
+
+		if (leader && leader->evlist && leader->core.fd &&
+		    leader->core.nr_members > 1 && fstat(fd, &st) =3D=3D 0) {
+			struct evsel *member;
+
+			for_each_group_evsel(member, leader) {
+				__u64 *m_start, *m_acc;
+
+				if (member->disabled ||
+				    !tool_pmu__net_events_compatible(evsel, member, &st) ||
+				    member->process_time.synced_disabled ||
+				    !member->process_time.start_times ||
+				    !member->process_time.accumulated_times ||
+				    xyarray__max_x(member->process_time.start_times) <=3D 0 ||
+				    xyarray__max_y(member->process_time.start_times) <=3D 0 ||
+				    xyarray__max_x(member->process_time.accumulated_times) <=3D 0 ||
+				    xyarray__max_y(member->process_time.accumulated_times) <=3D 0)
+					continue;
+
+				m_start =3D xyarray__entry(member->process_time.start_times, 0, 0);
+				m_acc =3D xyarray__entry(member->process_time.accumulated_times,
+						       0, 0);
+				if (!err && *m_start !=3D INVALID_START_TIME) {
+					__u64 val =3D vals[tool_pmu__net_event_idx(
+						evsel__tool_event(member))];
+
+					if (val >=3D *m_start)
+						*m_acc +=3D val - *m_start;
+				}
+				*m_start =3D INVALID_START_TIME;
+				member->process_time.synced_disabled =3D true;
+			}
+		}
+		return 0;
+	}
+
+	if (tool_pmu__has_start_times(ev)) {
+		if (!evsel->process_time.start_times || !evsel->process_time.accumulated=
_times ||
+		    cpu_map_idx < 0 ||
+		    cpu_map_idx >=3D xyarray__max_x(evsel->process_time.start_times))
+			return 0;
 		nthreads =3D xyarray__max_y(evsel->process_time.start_times);
 		for (thread =3D 0; thread < nthreads; thread++) {
 			__u64 *start_time =3D xyarray__entry(evsel->process_time.start_times,
@@ -1729,27 +2125,91 @@ int evsel__tool_pmu_read(struct evsel *evsel, int c=
pu_map_idx, int thread)
 		break;
 	case TOOL_PMU__EVENT_USER_TIME:
 	case TOOL_PMU__EVENT_SYSTEM_TIME: {
-		__u64 accumulated =3D *(__u64 *)xyarray__entry(evsel->process_time.accum=
ulated_times,
-							     cpu_map_idx, thread);
+		__u64 *accumulated_ptr =3D evsel->process_time.accumulated_times ?
+			xyarray__entry(evsel->process_time.accumulated_times, cpu_map_idx, thre=
ad) :
+			NULL;
+		__u64 accumulated =3D accumulated_ptr ? *accumulated_ptr : 0;
=20
-		if (evsel->disabled) {
+		if (!accumulated_ptr || evsel->disabled) {
 			delta_start =3D accumulated;
 		} else {
-			__u64 *start_time =3D xyarray__entry(evsel->process_time.start_times,
-							   cpu_map_idx, thread);
+			__u64 *start_time =3D evsel->process_time.start_times ?
+				xyarray__entry(evsel->process_time.start_times,
+					       cpu_map_idx, thread) :
+				NULL;
 			__u64 cur_time;
=20
 			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread, &cur_time);
 			if (!err) {
-				if (*start_time !=3D INVALID_START_TIME && cur_time >=3D *start_time)
-					delta_start =3D accumulated + (cur_time - *start_time);
-				else
-					delta_start =3D accumulated;
+				if (start_time) {
+					if (*start_time !=3D INVALID_START_TIME &&
+					    cur_time >=3D *start_time)
+						*accumulated_ptr +=3D cur_time - *start_time;
+					*start_time =3D cur_time;
+				}
+				delta_start =3D *accumulated_ptr;
 			}
 		}
 		adjust =3D true;
 		break;
 	}
+	case TOOL_PMU__EVENT_NET_RX_BYTES:
+	case TOOL_PMU__EVENT_NET_RX_PACKETS:
+	case TOOL_PMU__EVENT_NET_RX_ERRORS:
+	case TOOL_PMU__EVENT_NET_RX_DROP:
+	case TOOL_PMU__EVENT_NET_RX_FIFO:
+	case TOOL_PMU__EVENT_NET_RX_FRAME:
+	case TOOL_PMU__EVENT_NET_RX_COMPRESSED:
+	case TOOL_PMU__EVENT_NET_RX_MULTICAST:
+	case TOOL_PMU__EVENT_NET_TX_BYTES:
+	case TOOL_PMU__EVENT_NET_TX_PACKETS:
+	case TOOL_PMU__EVENT_NET_TX_ERRORS:
+	case TOOL_PMU__EVENT_NET_TX_DROP:
+	case TOOL_PMU__EVENT_NET_TX_FIFO:
+	case TOOL_PMU__EVENT_NET_TX_COLLS:
+	case TOOL_PMU__EVENT_NET_TX_CARRIER:
+	case TOOL_PMU__EVENT_NET_TX_COMPRESSED: {
+		__u64 *accumulated_ptr =3D (evsel->process_time.accumulated_times &&
+					  cpu_map_idx >=3D 0 &&
+					  cpu_map_idx < xyarray__max_x(
+						evsel->process_time.accumulated_times) &&
+					  thread >=3D 0 &&
+					  thread < xyarray__max_y(
+						evsel->process_time.accumulated_times)) ?
+			xyarray__entry(evsel->process_time.accumulated_times, cpu_map_idx, thre=
ad) :
+			NULL;
+		__u64 accumulated =3D accumulated_ptr ? *accumulated_ptr : 0;
+		int fd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+			  xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+
+		if (!accumulated_ptr || evsel->disabled ||
+		    cpu_map_idx !=3D 0 || thread !=3D 0 || fd < 0) {
+			delta_start =3D accumulated;
+			break;
+		}
+		{
+			__u64 vals[NR_NET_EVENTS];
+			__u64 *start_time =3D (evsel->process_time.start_times &&
+					     xyarray__max_x(evsel->process_time.start_times) > 0 &&
+					     xyarray__max_y(evsel->process_time.start_times) > 0) ?
+				xyarray__entry(evsel->process_time.start_times, 0, 0) : NULL;
+
+			err =3D read_net_dev_all(fd, vals);
+			if (!err) {
+				__u64 cur_val =3D vals[tool_pmu__net_event_idx(ev)];
+
+				if (start_time) {
+					if (*start_time !=3D INVALID_START_TIME &&
+					    cur_val >=3D *start_time)
+						*accumulated_ptr +=3D cur_val - *start_time;
+					*start_time =3D cur_val;
+				}
+				delta_start =3D *accumulated_ptr;
+				tool_pmu__net_load_group(evsel, fd, vals);
+			}
+		}
+		break;
+	}
 	case TOOL_PMU__EVENT_MEMORY_SIZE:
 	case TOOL_PMU__EVENT_MEMORY_RSS:
 	case TOOL_PMU__EVENT_MEMORY_PSS:
@@ -1854,7 +2314,7 @@ void evsel__tool_pmu_exit(struct evsel *evsel)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
=20
-	if (ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME || ev =3D=3D TOOL_PMU__EVENT_US=
ER_TIME) {
+	if (tool_pmu__has_start_times(ev)) {
 		xyarray__delete(evsel->process_time.start_times);
 		xyarray__delete(evsel->process_time.accumulated_times);
 		evsel->process_time.start_times =3D NULL;
diff --git a/tools/perf/util/tool_pmu.h b/tools/perf/util/tool_pmu.h
index a0ee80e46fa0..0674f4d83130 100644
--- a/tools/perf/util/tool_pmu.h
+++ b/tools/perf/util/tool_pmu.h
@@ -50,6 +50,22 @@ enum tool_pmu_event {
 	TOOL_PMU__EVENT_MEMORY_SWAP_PSS,
 	TOOL_PMU__EVENT_MEMORY_TEXT,
 	TOOL_PMU__EVENT_MEMORY_USS,
+	TOOL_PMU__EVENT_NET_RX_BYTES,
+	TOOL_PMU__EVENT_NET_RX_PACKETS,
+	TOOL_PMU__EVENT_NET_RX_ERRORS,
+	TOOL_PMU__EVENT_NET_RX_DROP,
+	TOOL_PMU__EVENT_NET_RX_FIFO,
+	TOOL_PMU__EVENT_NET_RX_FRAME,
+	TOOL_PMU__EVENT_NET_RX_COMPRESSED,
+	TOOL_PMU__EVENT_NET_RX_MULTICAST,
+	TOOL_PMU__EVENT_NET_TX_BYTES,
+	TOOL_PMU__EVENT_NET_TX_PACKETS,
+	TOOL_PMU__EVENT_NET_TX_ERRORS,
+	TOOL_PMU__EVENT_NET_TX_DROP,
+	TOOL_PMU__EVENT_NET_TX_FIFO,
+	TOOL_PMU__EVENT_NET_TX_COLLS,
+	TOOL_PMU__EVENT_NET_TX_CARRIER,
+	TOOL_PMU__EVENT_NET_TX_COMPRESSED,
=20
 	TOOL_PMU__EVENT_MAX,
 };
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

