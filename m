Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919962;
	b=I9jg9uyydQGsk4cMltCUCvf1s1hD7yxeoE6VlkkN8t2pD7jAoZRZLHMaCd817by+HMp6
	 6wT3Q+LayExdiHefQ37ewIS0O1nxc/JayxkvdttzwYiTHRQkDJV+23Lsc4B/T7t/iFR/4
	 6WfZqSbgFD7Q+S+Zt1m/u4Cg+cPKqvPKSnHN58eHo2xEDFqGRA4cbawhb5QV7QTqgB2oP
	 Wt55kOwoiaCUi6QwFawv7B6OM1LHpTVhYzmjZb+vxViR4jnjcQGZRpFmqQ59OQ/9Yzwxg
	 mFBsfjNIS0bV9FFL9c0O26Rk9RDMNB/eeZ15br9QXFYn+i2jEm88APfxskqU4M/3xwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=GblTLgfSY1wJwx7GKb2W0jKr0lGbG4Q9Q0871+1JfgM=;
	b=lscpuZ9B3/8cpBY2uCNBr4uPJ5MpsS7YJ4DrsLysTTqlE4epJKCURzYUvH5I48o+Vos8
	 A9Vj9M0LphLX+AwxcZz2KOjpLqq3Np4YgkmTyLYI4dmiYlWfc9IdsFrs4fpvF5ThMwpPQ
	 Df/zp9JUS75jXI0xOz89LUEqJAH2ck2mpmuNk5Aazg4QRNZbAagRVi2jOExws7jZamx4p
	 hm38jlv5wcLJX74WhOgb5Xy1du2JksM6Y1vTUDwNTfclA1sFq+TeBuGq0uIu8uFeWLFU9
	 gvy0vl6dVE4Sw0qwCMaPIRaVWuUmo096+UOi/4dOQM9OfRv2lJeLA4WeZX95bcfyN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sx4UoFX6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5AA606A6A2
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5AA606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sx4UoFX6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3edaso784904f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919961; x=1797524761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GblTLgfSY1wJwx7GKb2W0jKr0lGbG4Q9Q0871+1JfgM=;
        b=Sx4UoFX6PU8n4gHc5O/l8kC/jcC8guVcs43lfVitwe/En2Ni9u6TGHkraXjwqFrITV
         WLHIpyM+G7XeNQbfJO6JL2FX/wmYxFXHbbN5vxSivMuRKYF943TpQHyK3YGoh7pkaVkA
         f9QCeFZJREAlJv0AKyi0BjVtumaclfOc80bWqwBma8Ij2lp9Yop8uLtomfk001A0htdo
         sjwJVl19NYWphB4bUFqvt1WmcuYl5gFjTvmvNhbnBKDO3zyqSLUVilwDySHoDKwETSfV
         OYor00X34xW2ptxe9lqCRdOYaqPpJImIu6XfsGwXcUXiGrjWlhzHuT2eOtmp8oVpy4Mf
         NNxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919961; x=1797524761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GblTLgfSY1wJwx7GKb2W0jKr0lGbG4Q9Q0871+1JfgM=;
        b=pacHTd3wgN7QJZ6cJlSs5Bvmb3mZCPeupOBHhLJEyhn+uAkfon0Q6pCZM4Qm3VDOXk
         ZWZ+n+JLyEHy7ym8e4rY8foZG6mZ6nQbEKYn2tc8fqzEGIiOgAkz5e3CWWDoZSHZeEHv
         ZWiwEzjTPw7Sgr+rQU8Q1PZCmlSgyhAoAVO7VnBoauH9k4MtChQlAWdz6zvuJraMEfvI
         xkdPqIjVzAE4zp8HoDXNBiWJpxwpRj1GteCRIAZsMiF5fXyBLPYwp6D9PVZWaugd1aXl
         C30MatirHI2WZDOygCBPKn0eLTvdNDJjyS92lU8HvxDR5+DV33q/d1FxH0dBKLw4jvox
         +T0A==
X-Gm-Message-State: AB4q+uFzPQVD1HSzR9TWZLuCQhppXxHBR8vaRupEpP+pM5TYuJfEHFB2
	cch22TEUvukVxVWx92DtY7YWf9y3yvciYRHAGxtILHAfWFhlGYxVNWomQ78ttZIdmNk=
X-Gm-Gg: AZFdTZfDCHRIYVGmMy0ft02BK9oIXC4lANiv7DNIVPQMV6jatPtumyG7t1xy+rm6uIx
	klpcOi2esZfNHNbqqN4/Xw+y4RS0cpU4/4UugDgr+TBVIZBkDcYAeoWQ2iiBl/apuXdLsbX8A7B
	QNo3kGkIzUYN9Loi9/0liG2E9mUbCpMeLNqJaGeKAF2RkcYPmdNjN//BKMdWEP8FZmCsIgpDWSC
	aUI68VDv2Z+lfNP2xmTtGKXDYIsg2qMsRww9xo9if6s4A1IzDyQwd7AXJ8ludPWlAaLqacVtwFV
	NUtxI+rj+V1PAf0Bhx5dj7WywzEO+z3R/46O56Tq+xIiMHNkmQP3aVReDdDdqgUS8ODv26zXlxM
	L/ss6d9hsRKSy6jOa+aejyrTXI8E5la0Bs8uh4iphGc8aKs+Qkgp26lLl2ZTezroAQhDlOK/+xB
	yDWK1WDrTJdfoVi5UVCA8+RAn+WHciQNDFHIGke7y75yvDDn5zq8ax09rjVH+dDPSIdKBouWp+c
	IAUvJm4zdlXdVKYKEVXFZ0BoI7A5kPiqCrzI31+X5V6HPUC+eL8gVuaNO+lr+819KrKpeieI+fg
	qwYa414Ezxjf26ZqGfXkRN7EU8jRfwvW
X-Received: by 2002:a05:6000:2204:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4e1b98d0fcfmr6008778f8f.17.1796919960984;
        Thu, 10 Dec 2026 08:26:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:00 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:25 +0000
Subject: [PATCH v2 05/35] perf cs-etm: Use the exception level to tell
 kernel from user
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-coresight-jit-v2-5-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

cs_etm__cpu_mode() decides whether an address is in the kernel by
comparing it with the kernel start address. On arm64, modules are loaded
below that, so module code is looked up in the thread's user maps which
results in a decode failure.

The exception level of the trace is known for ETMv4 and ETE, so use that
instead and only fall back to the address when it's unknown. This
enables the ability to decode trace from kernel modules.

Fixes: c9a01a11dfe6 ("perf tools: Add support for decoding CoreSight trace data")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  6 ++++--
 tools/perf/util/cs-etm.c                        | 12 +++++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index b9397151748b..f133e11ccc7b 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -462,7 +462,8 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	packet->last_instr_type = elem->last_i_type;
 	packet->last_instr_subtype = elem->last_i_subtype;
 	packet->last_instr_cond = elem->last_instr_cond;
-	packet->el = elem->context.exception_level;
+	if (elem->context.el_valid)
+		packet->el = elem->context.exception_level;
 
 	if (elem->last_i_type == OCSD_INSTR_BR || elem->last_i_type == OCSD_INSTR_BR_INDIRECT)
 		packet->last_instr_taken_branch = elem->last_instr_exec;
@@ -607,7 +608,8 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 
 	packet = &packet_queue->packet_buffer[packet_queue->tail];
 	packet->tid = tid;
-	packet->el = elem->context.exception_level;
+	if (elem->context.el_valid)
+		packet->el = elem->context.exception_level;
 
 	/*
 	 * A timestamp is generated after a PE_CONTEXT element so make sure
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a75b550f1267..0bc54c281ad4 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1134,8 +1134,18 @@ static u8 cs_etm__cpu_mode(struct cs_etm_queue *etmq, u64 address,
 			   ocsd_ex_level el)
 {
 	struct machine *machine = cs_etm__get_machine(etmq, el);
+	bool kernel;
 
-	if (address >= machine__kernel_start(machine)) {
+	/*
+	 * Prefer the exception level when it's known, because arm64 modules are
+	 * below the kernel start address.
+	 */
+	if (el == ocsd_EL_unknown)
+		kernel = address >= machine__kernel_start(machine);
+	else
+		kernel = el != ocsd_EL0;
+
+	if (kernel) {
 		if (machine__is_host(machine))
 			return PERF_RECORD_MISC_KERNEL;
 		else

-- 
2.43.0

