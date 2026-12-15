Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370437;
	b=cyydTlb8eONJIpnuOhplOaGo+oT3dV6PpC9O9Nnq+6+SEyWPEOyY9ALq+WPBy7/4FL84
	 hktnAksRwgZxD9AKHVgkP4+7y2cB2l541IpgjKfMcBXSZ0oZh25n9Md9TQASmKs4LZcva
	 nMt2y2Gbu1/+jv2jWdwujRdngcz/bJ+dw+B5Ydq4Qj3rvbtRB8Urx2w0pl2S1EEEwaYG5
	 784EjCmxlXGYi9WLvQzP5TQf7aP+slU1/zBPKa/Z220ZZDu9HPxO+2LpjRe0YfTmAo8on
	 zJFYvQMZgMnTG6vOa/1MYtNONS+RCCTnmZ03M9/N0a0hSEZgKje2ngjteCUxzJIC0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ujrLiWrRNrlTsAUGUW4mOXVgjdHjQwfSkgIAGQvPJwM=;
	b=XTnWzng5XjT9+4lfFT+8GCsjVdpQcOTzcFZ60WNsVx0xXtFovroSFOeXHfN0LvsVfB6t
	 MvnxZAieNDNQAN95+EfVrkG0/vf4DzAt4ieTH8yvR7TpnIK3Yi73s9ZBxFpKtHfvvuuli
	 s0x4ZQ2U80yPx3gzZ7caaPRhtQ+mAqQcUDf0mfJX+vf0zF0fi32dilinzQCS07VQQbRpq
	 JinRhEpBJAFmLlnpOBaxqPJpTknlfkrCpNxLNWxTkgWhyEAvzsuSsr07E8iYfOyGezZov
	 9D+/F+6KInE0s+RTce9dwOBlrh2SlFeQvMbQpcNKG//OagKS85RjEjwaGvm9BOKBLNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TMJ3kxR4;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD75606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD75606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TMJ3kxR4
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1302424eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370435; x=1797975235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ujrLiWrRNrlTsAUGUW4mOXVgjdHjQwfSkgIAGQvPJwM=;
        b=TMJ3kxR4UQVZNocHbzJdXoBL1Y8APNIXQ9Yhib6toolJ1x3ostqZ+AC1Hr6ZYjHUEd
         XX0tePswETwJFk/62ZGG/S1QaOwWZoJ0ptwe7GLDkn0DDCglX5DvXq32fNZDlvqIZXVF
         tmfYotM7fzcu53TDJVEgwCCRkFg8CLIWMfLNcTsjEpcoNM/8XYPwUYz8UUCXd+H8pLYn
         JBhqzwGZnio7MUaDKp2Ms1jo0wpghyWFKB7CZpVpMquC6SGifJhDVRKhdPAJeQP2KxCH
         8EcNmDKAaP/MCJdszk+TQftj4tFXcOxb/tTw0r9bGtFaIqbq6NhrerrJrO5FG84OqsS4
         V68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370435; x=1797975235;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ujrLiWrRNrlTsAUGUW4mOXVgjdHjQwfSkgIAGQvPJwM=;
        b=X16SPhIIW2B9xeaXcSCf0w8ILY+IupQ5lOnotCbJ8Gl2ZqqoqsRUqm3ph+WjGvBHuv
         TiCBM+Q7BuvwxS6kCC/3PG5Le8A1i7NR/xdcAw8VdZzqtUL3di/MWxQOr7lM0jsMMUlj
         09U4GjmZSE4MR8cL5EPFBBtraPxcdhWCr0gna96iHFi3KZPpmEQuViVhDTaFbn5PObfC
         9Noq6ppYJmtNSdM3pj4r+Cpm/yHcfwvpc5Zi4LeSH7vBA/HVcOqD6OnX1NYAIGZBwVeh
         oRRfxwGfQ5zbnidRP63NIINtioHEsjOWHosah1PCwAfB2WyfwHrc4Zhsz5Pro8NrgCS7
         7IUw==
X-Forwarded-Encrypted: i=1; AL+hErGY2o3rhvTIP0gK70hJTh7dr9xUM37xj7oPPhzGDtsyWQ7bMxc27AzzjGaS7e2QnMqSVg5ssdrjDfcCJ2LdaiPW@vger.kernel.org
X-Gm-Message-State: AB4q+uGwx1U3zSJtcWJ0R4A8mFm5LKz+a4CdKsBEyw2caBnPA8Vhf1pC
	cT4CqglZCXRQjcZiFCn/8ohTXV8rBHDnuSEWvd98ED2tOLlc5PdB9yjQkEqpTAFavXW7EW+fDYf
	RUX+3km86Bw==
X-Received: from dlgx5-n1.prod.google.com ([2002:a05:701a:ccc5:10b0:1b7:83e2:6adb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:281:10b0:1b5:8f84:57c1
 with SMTP id a92af1059eb24-1b8ed824bb8mr42647c88.21.1797370435221; Tue, 15
 Dec 2026 13:33:55 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:30 -0800
In-Reply-To: <cover.1797367001.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797367001.git.irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <fb4ea6b400c63e11b89964bc7c52313c537b079a.1797367001.git.irogers@google.com>
Subject: [PATCH v2 11/11] perf vendor events intel: Update sierraforest events
 from 1.18 to 1.20
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Perry Taylor <perry.taylor@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The updated events were published in:

  https://github.com/intel/perfmon/commit/3bee0a817a6516d3d5e4086bee8cc79f9=
fd9c324

Re-generate sierraforest events with create_perf_json.py:

- Add MEM_BOUND_STALLS_IFETCH.L2_MISS and
  MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD events.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/arch/x86/mapfile.csv       |  2 +-
 .../pmu-events/arch/x86/sierraforest/cache.json  | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 59254df7bfaa..0e02bfe54fae 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -32,7 +32,7 @@ GenuineIntel-6-(CC|D5|E5),v1.13,pantherlake,core
 GenuineIntel-6-A7,v1.06,rocketlake,core
 GenuineIntel-6-2A,v19,sandybridge,core
 GenuineIntel-6-8F,v1.41,sapphirerapids,core
-GenuineIntel-6-AF,v1.18,sierraforest,core
+GenuineIntel-6-AF,v1.20,sierraforest,core
 GenuineIntel-6-(37|4A|4C|4D|5A),v15,silvermont,core
 GenuineIntel-6-(4E|5E|8E|9E|A5|A6),v59,skylake,core
 GenuineIntel-6-55-[01234],v1.37,skylakex,core
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/cache.json b/tools=
/perf/pmu-events/arch/x86/sierraforest/cache.json
index 1fd727068a99..80ff1a064d87 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/cache.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/cache.json
@@ -137,6 +137,14 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x1"
     },
+    {
+        "BriefDescription": "Counts the number of cycles the core is stall=
ed due to an instruction cache or TLB miss which missed in the L2 cache.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.L2_MISS",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x7e"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an ICACHE or ITLB miss which hit in the LLC. If the=
 core has access to an L3 cache, an LLC hit refers to an L3 cache hit, othe=
rwise it counts zeros.",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -153,6 +161,14 @@
         "SampleAfterValue": "1000003",
         "UMask": "0x78"
     },
+    {
+        "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an ICACHE or ITLB which missed all the caches, a sn=
oop was required, and hits in other core or module on the same die. Another=
 core provides the data with a FWD, NO_FWD, or HITM. If the core has access=
 to an L3 cache, an LLC miss refers to an L3 cache miss, otherwise it is an=
 L2 cache miss.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x35",
+        "EventName": "MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD",
+        "SampleAfterValue": "1000003",
+        "UMask": "0x8"
+    },
     {
         "BriefDescription": "Counts the number of unhalted cycles when the=
 core is stalled due to an L1 demand load miss.",
         "Counter": "0,1,2,3,4,5,6,7",
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

