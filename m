Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055658;
	b=0hFgSidXl6nSRrd0LrHAyV1X1F0c7N0XyyOEvpQRjXuqHH28nlVHWTOH0gzs0feyzn/2
	 2YlLzGWDXF8wxhOYRs6Egw/c3qYv96pf+R3TycnjNmWuNEpJWmWNfpMqtUa5obiRDbUJl
	 TaUTD275y+QX4MgM4ni2+vtof/FWW4MEkCH/Nm/Zn02rbmpl1qZdLxzlVMLD+0/bsQxpv
	 J1y6WCckrXhUKXyufGteD3Jx0dN12TICiytjgyNoQLw+nf92afJYP0VR05fV+caoQX0vE
	 3EWSt+9Ve+TOrZv7tuAWjr3MIRJnuXBa5sCb6lIBBv84hEdWwBFxG3Rob8uNo3nx7jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
	b=PbewzCVSdq2RpdDwSAinSsOivgpkECb0ah4GFyh2Dp2ntcgpLI2rb/fIeKWLN4XBdMMU
	 A24Hk1K+V3IAtFCPCxe7+pSyGpX4drrhWiQYZQllHg4VVna9Vll/jEsqYcRtyfSic+TgN
	 2PyXeunpIXQJOKeM8UGHllVZxY+ULNRUOOdXHw5XWZAkl8463Of0guSZStAWyk0snVUrQ
	 lPQ2we5TgfLU8lth4TBhws9bnOvGaYwSGKuFwobJqJXHrmapHYprLuUBCreA/nHuOuE4s
	 zY13ljLZOVtT9gd0yRXdVcpArhz+qksaeV6V8zFBPrxxF2jQsynqrAusZQb4O46C3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T3HMBL44;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94171606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94171606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T3HMBL44
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so9285917f8f.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 08:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055657; x=1796660457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
        b=T3HMBL44jn5OeNR9gZXM+go3sNvsnT6VInAVxkCPivr2FEnh2qlhY5xSQzRxjwP+Vz
         /79E+2tq+LhJ4+c1m8JH77DfJpT7y/7kC10N+TdQDl3jllXQTz9+GdvVj/XfVcTu08JL
         Kmy9z501+3uKZu7HCtPfzL7eii9p4fXCb8YRuaYj9tFichaqsxxifk/Z3FHR1i058Guw
         RHhiKDKXQv9LnGiO+1oHKOIBpiALSKi9ijI0PlOOr00vBwq3072eeMrGXYlQymz7pz/p
         spLZvONsmNUqcu9oXyYICQMAydSt85BMsBoixTdlYQEliJYjdgcoS9gCICEe1SmrWFwY
         qhlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055657; x=1796660457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
        b=Y/9UMk4Xpb2zWBuihO6IA5DlVe0D/Ir//1fYDF5NJd8ImCWIhW+oT4zNPjihFhhxjh
         7ZdRWTpfMU53Avqf/XJ1OpZ2kBcOOXY22RRT/ccWkgQRAZyV8jDZaHZbB1ulfWJQB5xh
         Ms/HKofjon0OxW1/yMJxj0+1Y589yreOApSq9Gj0t6lm8yEk2oJeHia993NcRW9fS3ue
         MANoE9t5vX0nPcPDxWn/0wfqffS6TUgvEFn4EWGhKZXI7w53MEPn7JdD7rVUyN2VVWJH
         ESPHY2YmEAli+K7TWa+srMNxlskvBug08/CLomOVJwB+HzBUSrXIrpe52OvbnN+fmOKd
         /R5A==
X-Forwarded-Encrypted: i=1; AL+hErFi5+uRsIYiXsH8Pe4QL5TrYwuKr6s/o2SsB++cx+3IIaMhmLuP8H89BVpQ/1yo1kdocMvLAgF7zhI7ypaDxXaS@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kgo4js13w/DJydA7Hy74RjCP7YCJlNZZSTnoxbE50lUbjva8j
	SpHNGa6TFTBp49vm/2rWTx/ABV1BF+/HW+YxMorfUyZ6siSft3tEQcFd1R2O21+HeBE=
X-Gm-Gg: AZFdTZfhxp9/tao20ALXsf2hAe8L7B1n6VYYR60L+llYldk7ICN4AP4YLi+I8dNqqrn
	LLXeX1yxfODL/THvBQN65TTF/7NSGUJ8cU7ErZHGp5sqxC2e4hBZBEtAGQRefJmlsnw3J+RUJbQ
	FNPVlXu7LW/ZtGRzEZubedzWIGNuJWrUMi30t71d8cKOHrMePfRlQZiObIQYBh6CF+254r2OxTb
	7pLqKN4rEfrEmPlY3a8J61Yeiyji93O2K3bIzCBUyJjGa5QQfOIVGXwtGu+MhGSagzInioHSIFP
	+O1pK1ZQrAHtgs5A1fIv7gHJdaIYIPT4j3PMnHlWOnyDbFesMWnRZoG0UspVT02suKEUjdmVHGC
	GR+9pOK1W56fWOUEgJ3yCndqchMKQr8liE3qg3hbtffWxnRaBj5MP1znKqGlkr/BPD9KpdynlX4
	EEu3V7iY5lSZNvZfo8tH9vlNPQb0zN1vAgFxk2O83/YOW+Eq0s17pV7T/8S85TLFq036ei+nHke
	s9jSByIIzMsROpGcPHHjuJhUMMl3ue/TgTxQczidYHEZGic0gy8SR/9tsuyEng66ZMg7TFZ01Gf
	ZqcAQeA18DBkZ8ud/7le+qYXVM0JKOvVBg==
X-Received: by 2002:a05:6000:2082:b0:4aa:ba0f:c24 with SMTP id ffacd0b85a97d-4abb3956754mr66990935f8f.40.1796055656880;
        Mon, 30 Nov 2026 08:20:56 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:56 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 16:18:25 +0000
Subject: [PATCH v2 2/3] perf: arm_spe: Factor HW discard mode out of
 arm_spe_perf_aux_output_begin()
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
Message-Id: <20261130-james-spe-software-discard-v2-2-0d30ead79c6d@linaro.org>
References: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
In-Reply-To: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Discard mode doesn't call perf_aux_output_begin() or emit aux records,
and enabling it never fails. We'll add a second discard mode in the
next commit so it will be cleaner if there is a separate begin function
just for discard mode.

No functional changes intended.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 drivers/perf/arm_spe_pmu.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 159cd02bc69f..0f2ef6308b94 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -363,6 +363,11 @@ static const struct attribute_group *arm_spe_pmu_attr_groups[] = {
 	NULL,
 };
 
+static bool arm_spe_discard_mode(struct perf_event *event)
+{
+	return ATTR_CFG_GET_FLD(&event->attr, discard);
+}
+
 /* Convert between user ABI and register values */
 static u64 arm_spe_event_to_pmscr(struct perf_event *event)
 {
@@ -609,17 +614,25 @@ static u64 arm_spe_pmu_next_off(struct perf_output_handle *handle)
 	return limit;
 }
 
+static void arm_spe_pmu_begin_discard(struct perf_output_handle *handle,
+				      struct perf_event *event)
+{
+	u64 limit;
+
+	WARN(!arm_spe_discard_mode(event), "Expected discard mode");
+	limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
+	limit |= PMBLIMITR_EL1_E;
+
+	write_sysreg_s(limit, SYS_PMBLIMITR_EL1);
+}
+
 static int arm_spe_perf_aux_output_begin(struct perf_output_handle *handle,
 					 struct perf_event *event)
 {
 	u64 base, limit;
 	struct arm_spe_pmu_buf *buf;
 
-	if (ATTR_CFG_GET_FLD(&event->attr, discard)) {
-		limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
-		limit |= PMBLIMITR_EL1_E;
-		goto out_write_limit;
-	}
+	WARN(arm_spe_discard_mode(event), "Unexpected discard mode");
 
 	/* Start a new aux session */
 	buf = perf_aux_output_begin(handle, event);
@@ -782,7 +795,9 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
 		 * when we get to it.
 		 */
 		if (!(handle->aux_flags & PERF_AUX_FLAG_TRUNCATED)) {
-			if (arm_spe_perf_aux_output_begin(handle, event)) {
+			if (arm_spe_discard_mode(event)) {
+				arm_spe_pmu_begin_discard(handle, event);
+			} else if (arm_spe_perf_aux_output_begin(handle, event)) {
 				arm_spe_pmu_stop(event, PERF_EF_UPDATE);
 				break;
 			}
@@ -864,7 +879,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	    !(spe_pmu->features & SPE_PMU_FEAT_EFT))
 		return -EOPNOTSUPP;
 
-	if (ATTR_CFG_GET_FLD(&event->attr, discard) &&
+	if (arm_spe_discard_mode(event) &&
 	    !(spe_pmu->features & SPE_PMU_FEAT_DISCARD))
 		return -EOPNOTSUPP;
 
@@ -884,7 +899,9 @@ static void arm_spe_pmu_start(struct perf_event *event, int flags)
 	struct perf_output_handle *handle = this_cpu_ptr(spe_pmu->handle);
 
 	hwc->state = 0;
-	if (arm_spe_perf_aux_output_begin(handle, event)) {
+	if (arm_spe_discard_mode(event)) {
+		arm_spe_pmu_begin_discard(handle, event);
+	} else if (arm_spe_perf_aux_output_begin(handle, event)) {
 		arm_spe_pmu_stop(event, 0);
 		return;
 	}

-- 
2.43.0

