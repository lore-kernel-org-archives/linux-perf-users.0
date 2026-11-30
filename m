Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055658;
	b=qSX8b+9QX1jrnLs5oY9vxAtnPQrLRPrDf2gnIk6ZXuL3AyZ2zbUlKkBlii9CIA32cA6F
	 Jkju+0HDf5SXnH2kc6kzgO7nTWmqH3CZWAgMlOdqYnfjjL1O84OTkTdgejlg/yLp902Q0
	 NgzBhi7izq2+b/4DeA6T/Qybsv6uzfMe9Q2acCYLKKDilDHxej1wJmg7mga0sM01g/JDx
	 KzWvwP4D9b//YYPhfjD5bVrG0IucHGeuDWyO9rpbhbK9agrtmQOdQa4+4tq1FrtC45hND
	 tu6zmYTfvPuFUR8C99CE7rY+Sa78ct30IlUUtBJjvgw4SPhDCOkAOCA/c2w0Q/LCy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KInWaPgj74VGIlCu6ParKJ+Mt3mlrhJ4kX/aXhu5OKo=;
	b=inOBLbPx29K4Ptz9SsWSVkedt+mRJ3UhGYY5Q1EeAP83EqH6lLBgkx3wTOxA6uXdubsW
	 qS6+693dmKUGqvqtpOmV69n+O+UU2JuRpiAfURTY7lVrh0BOhJIPexXozEM3OTQB5GaOG
	 00qFDyhT4RP3E/DhdeskwDRbuhA/oeOTba9Dhm4Y6DT+K9lSTpLREmEsd61QLUJguKH9e
	 n7wMzKaeI/kPRbGwTRMjzm5xrTENwDPNuGbnhdzAYDMrR9ZUiYZlzi5ZQDJzx719QjorZ
	 RT5WSIETuMtyyEiNWrDaYz7UG4603S5zq75QvSeK17C9q58MZtWsjdv4wGvXjq/VL0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yr/gRF06";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A39C606A32A
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A39C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yr/gRF06
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so6799198f8f.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 08:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055656; x=1796660456; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KInWaPgj74VGIlCu6ParKJ+Mt3mlrhJ4kX/aXhu5OKo=;
        b=yr/gRF06BLSG2h1tltGcrz0bJcVNth9n08wHYqbDR0T2XIvCi8wojNnIDXONIaKugo
         cBjIOHXcx53gnVS8RylJvDnR/gFCC7tv9cw4I8wzzUvG68IyJRyc2sWQXsLEtnlRxjC4
         SVt4xOReqJtSAqv6nogb9iNRrMPL32C2HQ6kVThGa2jif5E9aewlljve+jiNWwcFMFl1
         y16paTD7QR8CXOAj1YrkWsj/VeMQHeWAGC1Ag3TMxxU+y1mHgN2TZXU3OonQgkUACFhq
         k8hrBDJILFUMYacWDjWePHBWegMehdzikm3GykqGpMsJuop5hf5ORGhW49qxxQ1OHPSC
         G8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055656; x=1796660456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KInWaPgj74VGIlCu6ParKJ+Mt3mlrhJ4kX/aXhu5OKo=;
        b=K2cT3FhdZFuI56EUEGxMFOJLMxJNgDw8BXAf+WBfgEoNtmQcOqCqsAplAReI+pfugx
         Q9U0QC9iIS3PCAuTXDwLshNsBtgCfKbP+U3/AQIcTb32INJj3uMGrEsMO0MxMC0N3YGq
         9/SdL98bKkGXle1RizXsTfhQ6AWZNRuXV0Rw+sPJdKXkuKC8pvZM9S/v2UWJmluq4fr8
         zjZyUHPTMgDmSSipG0wfBPV/efexo9qr68qhLRErGjsXhD+BYzcOHm/ZW4r0o3Khbie3
         8V+yFu2w4N7lGe93a4GDjimDvdfDT0Y7XnWlyGqgYC3lOwz39Xfk0eScotxA85w9bO2Z
         2T/g==
X-Forwarded-Encrypted: i=1; AL+hErGRxDnBP+O2yNp3HOV8lAk9GLRqrE3eE0pTSeP8T5/+T2oF/hUS1MVzZdTtPPFksjlN/D3OKTCNFMU6wRz8qVET@vger.kernel.org
X-Gm-Message-State: APuU4Z9BWI1HZs5YYYy2azKvXYPnTz60onjCWWSj71fY58CSktVB0zfO
	++yyUtT016B3gHttaGHPVkEe0TYErmt3w6KG0NHuJFXJRze9/0hZIprZDYrsUUnuyYQ=
X-Gm-Gg: AZFdTZe59SbgmCFFpLlfnZS+CBWACEFCP00x2uPEHu5CzYie1mc9Oi0nSVRc3AT91C8
	lh774xDH7C6CbeXADrBqXFKUNdjK1er9CTaQJNt9q+OKcnf62UALkoQTMrdFWn38ISfvuYebKmR
	OqkgxVod2jDcRLM3jnPKXk/aOx2JP7+mHonLu/ZgWGkFNEPy6WkCj7R93V6+wsx1/VrXSFMA9oZ
	ksqtrznJB3HAdBl9XndQe//l2i4YusIfTVw+KVodrLv8AnhYSQIL1WDIhtMe11Tcvq3f11/gIQg
	IuSkc6F8JHnbg4yTWPq22D1BMlbTFZRRr631Di1xdPkZlOuGC2Q6gqCqGe4/FnPNDKrARpyh2nF
	qZeAk+nYpKsEQ4tK9YW8sx5oG2mGt0S4qEYC5V076qMXng9ger0yboVjhIaW+fSJ41+UUOTbQkL
	CC8/eQS936MxN2SoQIestoQfKYPpHbvb7qztRAwkvtAbOYktyPsm9OySRjLELC4+YNNyQVkw5n9
	maEQ6NIX+0jfFlRce0EEtuMENVVKA+KgseC7aKbCxdy9tzVdULmYTSbrS8UuIyatiQKZ+nfK5vX
	/w3/zQC1c8Hu+ljy8PGMS6XSKjj6ZPAX
X-Received: by 2002:a05:6000:25ca:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4ac7595721cmr62241219f8f.40.1796055655913;
        Mon, 30 Nov 2026 08:20:55 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:55 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 16:18:24 +0000
Subject: [PATCH v2 1/3] perf: arm_spe: Factor aux output and flags out of
 buffer fault handler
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
Message-Id: <20261130-james-spe-software-discard-v2-1-0d30ead79c6d@linaro.org>
References: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
In-Reply-To: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Software discard mode will still want to handle buffer faults, but
doesn't have a real aux buffer to set flags or call
perf_aux_output_end() on. Factor the aux buffer parts out of
arm_spe_pmu_buf_get_fault_act() so it only decodes the fault, which
better matches the name and can be used by the new mode later.

This makes the arm_spe_pmu_stop() handling a bit simpler because it
doesn't need to conditionally call arm_spe_perf_aux_output_end() anymore
to handle the case when the fault handler didn't do it.

No functional changes intended.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 drivers/perf/arm_spe_pmu.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..159cd02bc69f 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -677,11 +677,12 @@ static void arm_spe_pmu_disable_and_drain_local(void)
 
 /* IRQ handling */
 static enum arm_spe_pmu_buf_fault_action
-arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
+arm_spe_pmu_buf_get_fault_act(u64 *aux_flags)
 {
 	const char *err_str;
 	u64 pmbsr;
-	enum arm_spe_pmu_buf_fault_action ret;
+
+	*aux_flags = 0;
 
 	/*
 	 * Ensure new profiling data is visible to the CPU and any external
@@ -703,12 +704,11 @@ arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
 	 * flag to indicate that the last record is corrupted.
 	 */
 	if (FIELD_GET(PMBSR_EL1_DL, pmbsr))
-		perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED |
-					     PERF_AUX_FLAG_PARTIAL);
+		*aux_flags |= PERF_AUX_FLAG_TRUNCATED | PERF_AUX_FLAG_PARTIAL;
 
 	/* Report collisions to userspace so that it can up the period */
 	if (FIELD_GET(PMBSR_EL1_COLL, pmbsr))
-		perf_aux_output_flag(handle, PERF_AUX_FLAG_COLLISION);
+		*aux_flags |= PERF_AUX_FLAG_COLLISION;
 
 	/* We only expect buffer management events */
 	switch (FIELD_GET(PMBSR_EL1_EC, pmbsr)) {
@@ -727,8 +727,7 @@ arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
 	/* Buffer management event */
 	switch (FIELD_GET(PMBSR_EL1_BUF_BSC_MASK, pmbsr)) {
 	case PMBSR_EL1_BUF_BSC_FULL:
-		ret = SPE_PMU_BUF_FAULT_ACT_OK;
-		goto out_stop;
+		return SPE_PMU_BUF_FAULT_ACT_OK;
 	default:
 		err_str = "Unknown buffer status code";
 	}
@@ -738,11 +737,7 @@ arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
 			   err_str, smp_processor_id(), pmbsr,
 			   read_sysreg_s(SYS_PMBPTR_EL1),
 			   read_sysreg_s(SYS_PMBLIMITR_EL1));
-	ret = SPE_PMU_BUF_FAULT_ACT_FATAL;
-
-out_stop:
-	arm_spe_perf_aux_output_end(handle);
-	return ret;
+	return SPE_PMU_BUF_FAULT_ACT_FATAL;
 }
 
 static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
@@ -750,14 +745,18 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
 	struct perf_output_handle *handle = dev;
 	struct perf_event *event = handle->event;
 	enum arm_spe_pmu_buf_fault_action act;
+	u64 aux_flags;
 
 	if (!perf_get_aux(handle))
 		return IRQ_NONE;
 
-	act = arm_spe_pmu_buf_get_fault_act(handle);
+	act = arm_spe_pmu_buf_get_fault_act(&aux_flags);
 	if (act == SPE_PMU_BUF_FAULT_ACT_SPURIOUS)
 		return IRQ_NONE;
 
+	perf_aux_output_flag(handle, aux_flags);
+	arm_spe_perf_aux_output_end(handle);
+
 	/*
 	 * Ensure perf callbacks have completed, which may disable the
 	 * profiling buffer in response to a TRUNCATION flag.
@@ -929,6 +928,7 @@ static void arm_spe_pmu_stop(struct perf_event *event, int flags)
 	struct arm_spe_pmu *spe_pmu = to_spe_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	struct perf_output_handle *handle = this_cpu_ptr(spe_pmu->handle);
+	u64 aux_flags;
 
 	/* If we're already stopped, then nothing to do */
 	if (hwc->state & PERF_HES_STOPPED)
@@ -946,10 +946,12 @@ static void arm_spe_pmu_stop(struct perf_event *event, int flags)
 		if (perf_get_aux(handle)) {
 			enum arm_spe_pmu_buf_fault_action act;
 
-			act = arm_spe_pmu_buf_get_fault_act(handle);
-			if (act == SPE_PMU_BUF_FAULT_ACT_SPURIOUS)
-				arm_spe_perf_aux_output_end(handle);
-			else
+			act = arm_spe_pmu_buf_get_fault_act(&aux_flags);
+			perf_aux_output_flag(handle, aux_flags);
+			arm_spe_perf_aux_output_end(handle);
+
+			/* Assume PMBSR only needs clearing for real faults */
+			if (act != SPE_PMU_BUF_FAULT_ACT_SPURIOUS)
 				write_sysreg_s(0, SYS_PMBSR_EL1);
 		}
 

-- 
2.43.0

