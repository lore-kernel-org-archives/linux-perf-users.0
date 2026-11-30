Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019224;
	b=kgIV+VPlaTDvoKJN8+B9Xiex6aPnKP5GmDCf5+d5WoBLJSK5IudJ/E5b1XQLwft29jjt
	 V75mJ+oD9Fhk00HlO7SPQmsT4+1UuqHPLiQ393slGMYEoAfKmszI27OmQecdGZ50QdjfF
	 NLMBgrBoA8VRXBES/z+BjwW81+FKzdLXV4eBJsyGxgxD7qHLk7UZEDAPqE8/rMdMLOcmM
	 IaKowDQHz8KYKdxcA0aYmPFj6Zh7Veiid48VuQAxEZbEJQMLoEZN/Vy8StZ0PNDW2GxsX
	 Cmt+TzW3k5L4t7k9/LcOoMsi9TJp+Oj+5Tz9LC/B7ZqptOLYrMXzu8m7TJTYUKPiUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
	b=JdBghKGtvl+2YbSF3Aq96A0zNNmsqrzGnac3ccK8bAxSrozTx4BH+8xzADz3RaYw71xh
	 I3VEkFzJgjcVb72X3tLes2P3gyS1tnGSEIqn5k484CZWEK33t6Bz2RqW5S9oPc0DR4jnL
	 JhFOQfBbyoTYhh9kVrNXPcpo971X89+nxR6XHieQGE2ndqZx1aHXygMqprUynzPgzMbuW
	 EF0D4sd4RYSfQyMSBYuCExD4q66q2qwWIC2VsVEZZRVfexPYLdORmkR989TS2orIFX8MD
	 ps5gh0cFpeAgvXJnhdbUal7DTGYuOgin6DyI37smn4YlPjAzUI3SkZb4VA6AVcFQT4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTb37zMH;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3F4606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 06:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3F4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTb37zMH
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3205519a91.1
        for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 22:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019223; x=1796624023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
        b=jTb37zMHdwGowk1nQ5H62InvR2RRTT0TF35djrbtdHdtjijOhFIRE+2UTuq5A8dARU
         s1bATcMmlAcxSjkcXL8SfIOXrbxYbpnTjl6pfKxXzH5XC9bbRp7mVlizTKBrQfd8H0hV
         LZhL0qIjsJvc8AwsxvlQLMMFmSG4KTD+mS8+sYZu+5fCp3bGSnAmB//Bpq+f2ShmnbbD
         hxMFZDPxgxkecMdfDJDBeZAK8jUe5DZBR6ZR4T/wwzu99FoYcNPb8bvqCjEck+govdK1
         QPcZol94UAOQZlUDgLbnIzZieGg51RCcuG6Zu193mxvk9gIkvY1aDP7mg3rCGOHp34aP
         mbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019223; x=1796624023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
        b=KUMetcvmLjyUyt1ACqqm1VpvvdXgWSIW3+HO9PM0/kZT8/Qv7Z38tIiDA3C99Mr0Bg
         EmBTlPleepdde07KeZ/HfFIEStFLuwYeBn72vxBmNNRziUcBF5F7uYK+adjjn//HGewM
         FohM71WFld7yfn04DM6l8B04DSJyCu75tLQmjuYC5MSrcNl36EyUlxo0G8hjm42FTs+k
         TS9t+WW5D/J32MpM5Hk+tsvh33VOmTiQH8uagriGSuqs9IDz5IyL4l7Pi34DBzosrfCT
         +vIBdV5LNcqKgqSMeVMIfvlusP+NE3Jyvk+ZQzH2s0fLAzm7Nd43fnNnIwl/RbUcgS1e
         pVXA==
X-Forwarded-Encrypted: i=1; AL+hErGxBnXa5qPR+6FOKxVl/we8Lq0KTNHliAuDgG2zqZwPOApr7WWd51VbPV7dklWM2CwLbLc6rIlO/vJ8W618GFsa@vger.kernel.org
X-Gm-Message-State: APuU4Z/CqfFw9FbUOkocgE7XFhQW++x1LiJDADwsUko2NTF0vzid55dm
	e66jonplRLJUhGTxIl7JjQbWYfp2V3xBNO9AgHbUPOtZi09b6WYLU3xc
X-Gm-Gg: AZFdTZeC3OOqP/rDD7u+HQJrCbzZ38EpL18tw8unv7aHxAyPEPZK00kyTne7S5J3RvV
	K56g6WiIgyKR4hx0qNAcsmN09XuwBF+jXsn6CcDsiGl+7jZ2YKuwQAg+57kpdSdnvQNzexJVdSw
	C8uMMidAqQa/eWgTpBOV/AK5wEqn5UYaduEUJTIyifr173hE8TIoEKWP00SbgAKsHR6RIW5AhpF
	ZGs9qbE1dtkquBvLfr13BnjD9QEgjhW+MhEAOPpUyIna9SsOxetD4r0sTSyLRk1K40xOsXQxwYE
	SXOW+mVjDcT51hbcT6h767Xv2CWZbqsz6GEMoR73kKy+5mgj6UVeL32iEBwLKYF2tIpm9GpvFT2
	jwTVAbsgNB1uhWDSVQLAIXv2R7mc9zTTCtazIfVdX6BsSBy0+BNiOVWsx8W/xbT4sR+uQ9Ywu9e
	v3VYTxM64PHrwOm5a+gv0VxPa4R1M35xVy/o/KMsLf3U5FPtLPKOOfro7OtCNSdg2BwbAKrgVm/
	Q67jlTMCcmLbjE/yZsYCIPnffMrQzcwsefUw7sdkzMV962cEZfs5fU0PY8urWq8RG9DY+1iCpCa
	5GtqO4vKeQDfDMlUH0vXAy887xU7qODnGtBp091GMgRZNYczS4XqVoM=
X-Received: by 2002:a17:90a:e7d0:b0:3b1:8396:ebf8 with SMTP id 98e67ed59e1d1-3b41c9325bcmr30003720a91.36.1796019223482;
        Sun, 29 Nov 2026 22:13:43 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:43 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter per-bit
Date: Mon, 30 Nov 2026 14:13:31 +0800
Message-Id: <20261130061331.90095-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061331.90095-1-leeonion.muyu@gmail.com>
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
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

The data source filter (config4) is only checked for the presence of
the FDS feature and never validated per-bit, so a config asking to
filter on data sources the hardware does not support is accepted.

PMSDSFR_EL1 is an inclusion mask which the driver exposes inverted:
a set config4 bit requests that a data source is excluded, a cleared
bit requests that it is included. Unsupported filter bits are RAZ/WI
(Arm ARM DDI 0487 M.b, D24.7.10), so they are stuck at 0: exclusion
requests are always honoured, but requests to include an unsupported
data source are silently dropped while the filter is active.

Probe the supported filter bits of PMSDSFR_EL1 when FDS is
implemented and reject configs which ask to include an unsupported
data source. Group the check with the FDS presence check so that
config4 is only validated when the filter is in use. Keep a full
mask when the feature is not implemented so that the field cannot
be misread as 'all bits supported'.

Fixes: e6a27290d800 ("perf: arm_spe: Add support for filtering on data source")
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/perf/arm_spe_pmu.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 0b1a088bb7c7..a0d0caf75145 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -93,6 +93,7 @@ struct arm_spe_pmu {
 
 	u64					pmsevfr_res0;
 	u64					pmsnevfr_res0;
+	u64					pmsdsfr_res0;
 	u16					max_record_sz;
 	u16					align;
 	struct perf_output_handle __percpu	*handle;
@@ -822,9 +823,19 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
-	    !(spe_pmu->features & SPE_PMU_FEAT_FDS))
-		return -EOPNOTSUPP;
+	/*
+	 * The data source filter is exposed inverted, so validate the
+	 * value written to PMSDSFR_EL1 (~config4) rather than config4
+	 * itself.
+	 */
+	reg = arm_spe_event_to_pmsdsfr(event);
+	if (reg != U64_MAX) {
+		if (!(spe_pmu->features & SPE_PMU_FEAT_FDS))
+			return -EOPNOTSUPP;
+
+		if (reg & spe_pmu->pmsdsfr_res0)
+			return -EOPNOTSUPP;
+	}
 
 	if (attr->exclude_idle)
 		return -EOPNOTSUPP;
@@ -1236,6 +1247,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
 		spe_pmu->pmsnevfr_res0 = U64_MAX;
 	}
 
+	if (spe_pmu->features & SPE_PMU_FEAT_FDS) {
+		write_sysreg_s(U64_MAX, SYS_PMSDSFR_EL1);
+		spe_pmu->pmsdsfr_res0 = ~read_sysreg_s(SYS_PMSDSFR_EL1);
+	} else {
+		spe_pmu->pmsdsfr_res0 = U64_MAX;
+	}
+
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
 		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),
-- 
2.34.1

