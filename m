Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709673;
	b=WYcpFE93hP39v7sC60RghSQpdndjUz4a+HFdYP6OrSTdCVPYXCwVKLLo9L8toaz+pC/x
	 H1JF0sSi+QOLjD99RQ6KapYZgApsZfAoaZSUSfaKyjJKPgWJ2HTRGYB8rLyT5zX+6UC5e
	 whHrD5F/ht2R9+8nnGe+Ri078CgXDCeoMO4VV1Vr/M4WEcw/rGp0yf7uVnNxFuGpn4ruj
	 fjWw6cgkGn3toWRJn2GDN5sb/eF1K3zaU4nHkc1+/5PuuE0M1b+WWfmGXCKNsvKWjd/ZY
	 jThXun/Ql2bflk2XCXLI/CC90b2CLQIPyA3PejhlN+43T135rrxeNnoKzoUg84urF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=9C740wi7mDYrR6/5HhbE5pxbjDjQkmPR1Rmx5NMaJAc=;
	b=odZrrdFmLwr4Ler7rsc0PmEd+K0SNFkT3Nh1VU+9dpXXVYOV6ypJna33pyJISnvh89Sd
	 sv21dV0TBL0zmwUkP2HS7dmeD+/ComNzKoFLqn18vRDr4/9YobfYo6ZwbJhX3FmWzGPOz
	 oBvHbsBrGIm5/RsnqLwJarfhCcJXaZ6Qn6vhbZJWt8/9VF9QvtuqWhR5+qDGOgq/K9ZVU
	 KR0sMJ8h/7s5RK6EGIQFvD26fiDzdZMl/gVZ7SUPJKLSQMJMq2U3ixXgi7TBzwzN/OkPI
	 3qY15Z1237XW/fk+Sv1tNCrG3xMmi/JtNnsVCnsOLNwJUdr7mEhxv0vUxKzLjUA+2Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JSuHg+KY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D94606A683
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D94606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JSuHg+KY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso51858165e9.3
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709671; x=1799314471; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9C740wi7mDYrR6/5HhbE5pxbjDjQkmPR1Rmx5NMaJAc=;
        b=JSuHg+KYylHin0PxpHqEn9v2NKpgMpTM8Gybd337nY0cOkoh654CqgO8Zi3D49CNOM
         mbkxwfHM+Gz6G39pXIkBxAx1/PcrR9kU2NI1HZ9wPzCRrTrs8drbQeqJvcLfJpT4ct33
         vx9QCZkXkQXPY0ZUd5nIE+o4Q4f8DOREqjEE3wRktTfG69IPQCUSF2SXDiqEAc7ZYq/q
         DGU4fTeZny7N+SG1yR98tgETgPH8Qd03qf6WsB9PgJQBplt7hp76sQEO4OkIZDSUhInU
         yG24tngm0OsLayiIK+SlX8U2PU676vb8Ua4HtHjjSK0tdH2csCEI87Ea6RIpH+jFU+IY
         RsTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709671; x=1799314471;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9C740wi7mDYrR6/5HhbE5pxbjDjQkmPR1Rmx5NMaJAc=;
        b=hmI5lGgF9ZgbrAbHwXXENTMCZH0tADGP5n/bG6FgC+JZsyBDuYyks28GFfOdMgaLV2
         scaMJFlQzfOsRLnj5NhM/Eyj2PAy9TIViXH2bRuA9CPvMoBNwmJgobkpZbZPmBsTnLYF
         gQW93RUA/NbE7zy72ulKxHvw2GsiEzhfd+VtXyYRLrENqOySPAfOK5RNcR7MvwpXPetL
         ibCR26NDztXIh1JwRI5femzguGadVxAHtR2fQ7DxP+dh/2A209WqBRf/WDb+Q32xhfA2
         1J2xe7WYh/RJy4gDJR6uJKvRFQyar6/hrLCG7ReCBp/IfVF7igCiuu+sNaxv8KhQq1Jb
         To6Q==
X-Forwarded-Encrypted: i=1; AL+hErECPeY2/F/dTHhca4xT4o5rjmmvgRtyIMRl/wPD46z33krneGULP8eV5NJ3GWh4T1gLErfyJrVLtHuXadeErwte@vger.kernel.org
X-Gm-Message-State: AB4q+uE5D7eccM2rFbbFRbTG9P1x3RRgihwBRZUMI5KyEAGuys8cNXJJ
	YLrwrS43z0iVo2aktvCCfjvrneLZDAFn6whomNkmsucJ8xBbORDda6Wf2kDOz5b8m24=
X-Gm-Gg: AZFdTZfqpEooDKz/VD4ns8jPj4n6a04zh/y6kq4sNpfJf1jDoNU74rv90tLhzr1xatX
	bAOwCRh5NHU7uaWGIFo6ELgIvSRXrxubA6VZhKBD+L/f2jBAhxDDB+ECfRMDgz1AFmkh/A5InVC
	pbH4JimXhy50b5Z7zlcEiJzKgCY5TV4EGgM+CCUKQiFKcjDvgPKZkXuZ3JVRnIli4Ma1z9sUTqF
	yC1SkoeHLX7vpX6EBXv1xcowW77Ee9nAfOuvTlGkLspe1DGFCyzRej9f622t8m5ZAYSVNIIAJlJ
	hrQ3Hv7hX0zLvE8shJrWetD0cmf47aECngMMcC9GeNNOYupsvjB7YmtxolboYFAgi3NHF7lSBJB
	fDx2fLEIVmsVMBPeuUEFQ/oaEaD4WKbGPxcL5nkh4qV8NJquCE1DCHxpkJgmg+8JnUXbLLMnyoF
	t30YNkI39jfuoASHj7TtN9PZdi2E67SMcESEFw9YVgfa/P465OuBjyiYBT/LxupX3r8qEyFiIV9
	ShNeuWUYNIWntaAi8vAkxcnIQnK0WOkUsIhhYo4j2kVsKQfD73EZYqbQNMxg74TrKKRHj8VnBCm
	4/X5BQU90i03O59YlvzCOwUhyROkPrVcPFkDafi4
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id 5b1f17b1804b1-4bf3b6671a1mr162723735e9.10.1798709671067;
        Thu, 31 Dec 2026 01:34:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm947024845e9.7.2026.12.31.01.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:30 -0800 (PST)
Date: Thu, 31 Dec 2026 12:34:27 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Fix NULL dereference in perf_pmu_free()
Message-ID: <azYho99WFobc5-CJ@stanley.mountain>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The cpc pointer can be NULL when perf_pmu_register() fails part way
through allocating the per-CPU contexts.  The hrtimer_cancel() is done
before the NULL check.  Move it after the check.

Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c4..29e4fa9d71c 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -13088,9 +13088,9 @@ static void perf_pmu_free(struct pmu *pmu)
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
-			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
+			hrtimer_cancel(&cpc->hrtimer);
 			if (cpc->epc.embedded) {
 				/* refcount managed */
 				put_pmu_ctx(&cpc->epc);
-- 
2.55.0

