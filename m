Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217680;
	b=llpnXqpbj7D3fssK1wkZ8CRkjHGRaVoNSN7wA6+jWksOG78977zAZhcopIvdF7KSDSeK
	 3m9LVv6LgQmBgvRe5d89KOGurRjCGZttHV+xmLOAfS5kooE2rgPySx1yzlDKeRGbur8Y1
	 42cJCh/tXVyo4KQBM078aNnI6ntwvVkro32c3gvAsWgQDgNARWD7Hvf77pulQLghLy7gB
	 /WSqqjFD/7c1cfqsLTihWjzV8TI93n4BEgvXVKgGoQEhKuxaXSMz0mT4pJ+eVj8Yc1Tua
	 L1lbVq/GYy13u8Wew8QE0iqtLO8uoPao+360uUJSobANWpIh06VM1qp/kOSIOijOYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DvvWMG387UA/sN7rd1/UF8ygYenjSP4bEmKVrnnLJjE=;
	b=pP/Bb1NRa2Ea7fdtas/szzGxPEWVBAOAPb86Ud3mGCRZafcGNs4Gk08hjj5BSeWKmka3
	 OUFw8onnsMFmV5mbGbAg+yhZF+nVpjFDL4wZhnLNXryJ5n26BaABVT7mMgEwMGOrcFa+J
	 y8QFzQp1cl2pcRT+ZN1mKyZovLb4fpcUsSgWOSZdupxMYfm2lqlTCRd9HYHIlGO7w9e46
	 MSWw5DWyVnTFqfT/hmowY9g8rRx2wCo8m0Rn0G+UfYrdTAm/YR3xNU/n1XDEHkfkRMSGs
	 rec80s8YMoeljcdqfeTnBSU0ss2JpDRuU4TfeeVnlGDaVZKuw6pyxX45Jzx7KJJSEog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBclc6r;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29D2606A33E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 03:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29D2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBclc6r
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so784185a91.0
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 19:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217679; x=1797822479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvvWMG387UA/sN7rd1/UF8ygYenjSP4bEmKVrnnLJjE=;
        b=vLBclc6rczvk+9ETxsdh7OsfgW2pDVZhkzXxdFQefhq9C6zKTXjmmtMthhZPAmPbyU
         JkCESFg2i8ZrgfOFHOGQrjQe44ohiTNs63WxqqktDpalLuODpjEQDWBLJogkgvdlNVup
         BSzordoR17hjgHOsj9Nzf5eFTQ6QLgqv62O7uSmlX7AJtfdXNQ0sej1ptadRaD7hCyml
         coDDs+yPb633ficdfpSU8YqPeepajSB8EFP/S51Fy/lXTZAdvJZT+0Q6SqSi4TDvtKJZ
         b5bwZV0+UzPit/aH7ycrncOBtGIKO3E0UaV6B/7wBqoYI/zWRu8UZSLuX7KyW9r9VqZq
         Foug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217679; x=1797822479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvvWMG387UA/sN7rd1/UF8ygYenjSP4bEmKVrnnLJjE=;
        b=R1YNYr5YMrc8di94swDnMufTY4myTPTsFC98iy9viOCAK6aG5r0PkdrnMVLfxBOe3g
         H+mciUc3yhPLSsaJRDu5nbTuM1ws6bXIA7uQnF5HN0pe5/7i9Pe80wrN9uNAQaii9o+4
         GdevXqVgiSA7GSN3VwWOVWLKvCHO1ralGazTW88fxyInB5AZTS996Jp/+28yPjkXRmuZ
         EWjzJ8XGqeAjdg5jyajvv3iGTOarTZaLgLp//iOVjgSggXbDuTGa+FfPgesn2vBcOdQA
         ClT0v2Y1TLhazeb+uA98VP/raHLHsTiPKNDLX15KgnBbyPIq7k12D+q+H5jWIhX6c3CR
         Cvjg==
X-Gm-Message-State: AB4q+uHgsmXKA9H4+ACE/4TK64m0YEgSLvFf6AEo0R99cJT4GnbLKbGm
	gPMzIJBIdbmuRL4RopqjGlj9XKAFifQvSbQUS9Sr19hjUYBaqr1cwmp4
X-Gm-Gg: AZFdTZeg1qjV0Z/eFy5jbFPhPJ4iOgmiH47YfEE1CqOMQNCjDcGbCxu4pgS2U8Mp+bh
	wRtSPNCPHm091mRS9WKmDfl1y0wzcSjt5hz9EZwYjTRl1y88nq4SdEKCyAfbQN1FgEK63ZiH51E
	P9x7UTVQF5HDapSFD8ATb6soM8sruyNAdV0Q5RlyeiBAw2p67DQFJuvSzfgc7PyCGINwFb2n2bd
	TgmKl136CY4m0HcPcPRw2OSjICfadsxsFbmlame1GoWkbuDafB/QY3bhP3P4SvhB0Ae8hAeysi/
	aXWSLjHmWg3kyeyFYt4YDAFVRnhUQvxcuu6qv14JRfSCff1y6ydvFRIyY79+S8BbKKgppnGNTyo
	IUYKIScu4hSJQUgYhsVqCf/D9B7wodBtKIs/LkpsLCkpioWIWIBSOooDfKNWWtfK+sQ2wKX3/0F
	GeZIFKcjA9G+YAo31qvq9OTAv2RuzyYyMaAs27pGUn6r54o01oo8wpPSqiBNixmCpWDvYajelkr
	Q0SFmloWIJImhIdBfMjaGslBIqGVH6CFDYYvW5gDfydJfw+gzAWKW/MKybbIVkBJGxbPLvAion+
	leJyW+LtGX8M/8c2849UIHwUbhxXEXJJ8OpL1IY4vlWnb2Y=
X-Received: by 2002:a17:90b:2b8b:b0:3b3:ab74:cc9a with SMTP id 98e67ed59e1d1-3b8e9b8e4c4mr3423490a91.0.1797217679107;
        Sun, 13 Dec 2026 19:07:59 -0800 (PST)
Received: from nixos ([115.195.193.204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm9246408a91.4.2026.12.13.19.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:07:58 -0800 (PST)
From: Thaumy Cheng <thaumy.love@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thaumy Cheng <thaumy.love@gmail.com>
Subject: [PATCH RESEND] perf/core: Preserve the hardware index field for missing branch stacks
Date: Mon, 14 Dec 2026 11:07:49 +0800
Message-ID: <20261214030749.1724864-1-thaumy.love@gmail.com>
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

PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
hardware index after nr, including when nr is zero. The generic fallback
for a missing branch stack currently emits only nr, unlike the non-NULL
stack path and the layout expected by perf's sample parser.

Emit an unknown hardware index (-1ULL) when the field is requested and
account for it when preparing the sample. Events without HW_INDEX and
samples with a supplied branch stack retain their existing layout.

This makes the fallback consistent with the ABI; no reproducer for reaching
this fallback with HW_INDEX enabled is claimed here.

Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>
---
 kernel/events/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..9c51c7a1ae80 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8499,11 +8499,16 @@ void perf_output_sample(struct perf_output_handle *handle,
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
+			u64 nr = 0;
+			u64 hw_idx = -1ULL;
+
 			/*
 			 * we always store at least the value of nr
 			 */
-			u64 nr = 0;
 			perf_output_put(handle, nr);
+
+			if (branch_sample_hw_index(event))
+				perf_output_put(handle, hw_idx);
 		}
 	}

@@ -8837,6 +8842,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
+		if (branch_sample_hw_index(event))
+			data->dyn_size += sizeof(u64);
 		data->sample_flags |= PERF_SAMPLE_BRANCH_STACK;
 	}

--
2.56.0

