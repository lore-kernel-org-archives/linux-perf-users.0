Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019221;
	b=NcfW9NyHNsamlRekvYs6UHRwLpKfwAG7kRlYQ1i0ygmd4qqFW07QsSsWoqSOl5VGtjvX
	 oXwspLnnneIDbklVELsTIF4wT5S0QsfYhIEsAArN5NIJd0nVW6G6C0FyV7vqB9F51YUoO
	 sXCjAHMsZ/AN4kOizyLld93AS9YiC44GJ1/cMdOqQ2827H+S+2pTmm7NH63lQP4vh9mNm
	 I3MVlVTZtzmk/jL7xeZJ8tZ7Y7lHT/DlN7EII6lENKybkOdippjWxj8HWQYJiXjiTXv+p
	 msuhl7tZy3SphxDPhOgJKy6lxo7pLy79b+Foq1L4jSyJUEx8GnKYdCGSE7agNMvowWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
	b=iZVd6VjGsPXC3QSaAmHUsmrOJgJBihV9zW0yonesEObK2wjtijz2yDnotosHINcP1vQY
	 caZNhpfAtHvT5NicfZZsZBXozz+qFejovs/tR34oQeIoTnfD8Wxk94Qa7q9odtnCwVu/y
	 ORH8f6Q/IXuLY35LS/1UY6c8uzkWrL6adb9opynCyaxIxfsDXkHCshQd1WpJcHm5RQVfT
	 M52aRvEfUpJZz0IcdVcwVqjDu1l5cGG6+wbffcq1f6ZKUJ1K+xASb+BVf/T87P0PlFEI5
	 peum6bId9Vuo9E46jMMCMpdd5Gx151/7gnhqFj8pBpryYfsKSUIjEdkokQ+vG1shHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asrkqIee;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9989606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 06:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9989606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asrkqIee
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03eeda984so54186495ad.2
        for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 22:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019220; x=1796624020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
        b=asrkqIeecZ2t95insIg4qgpB9gBOPakM7WwnGYgWrHcG4XmjQnjzrXwNQuqIfJ5g3S
         oUCtr1HSQ3Y3Z5ZPdkfzzAiMsOYWfQ2iLYBXW/80rsG0bCtUiBH/VbB5p2qMjkIZc7wp
         qMlv/nWk8mfg0DPxlvQZswSXts3eVyQloijST/zic0u5vjOFYO7uAUvr18ccyUbVG4MI
         ZTrJmaDLno889FYJx6nqRgqeRMDB7SM0uCcRsyh0B+doG4bgd2gAw7dcUazZXhoP9qAG
         tt6S1tUTXtV7Udt7IFEtRO0HDEZcHn1J81+1BBzzzzj92ZPTALA+OyCUXs/vZpylSryN
         scNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019220; x=1796624020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
        b=Y3c5g/P2IZf/X8OsOqcDko4CRSfwe4a6bjn2H3W7neq0g4ssz/uQr0W+GJ/jaAuc5R
         LX6O4XoH7QsjbrclVtR8TA0zINY6BQ4aSQqnXTtkaUASV9iybbZQzziuGNsT5AmZZPP6
         RLagqoYAFpZCqK/oiHR25gw8MoxgVhyvho/fwP5L4/Lsb4RUwY/2SeOd0/z0dl7sZVeO
         hgh0y3jOjVOAV6OfWeaHV22lxs6NZFgQjtmiG5QKxmjxWGrgzADrmzqtbuxTrsP+ie+v
         2XOFMwxV+Ef7jnu20Kd556Tk7ZHXBEysdEYgGE7LOJ1UX4g61WeDIR//h7lpmXg5AuS7
         qoQQ==
X-Forwarded-Encrypted: i=1; AL+hErEk/A4z/oZx8ZSJvF5o+KG8XCxMynisK6bceAbZL8frJE610Irs9UdcEgYFe69JDH1zPCi5Vgfes+oMnV6+Sosd@vger.kernel.org
X-Gm-Message-State: APuU4Z9GKv9TmAYlLArJN+coZoGO40TSCPVC7/MKM1puAB5QsYw9FTqw
	UGYBAKXjp8f9RPaReYmJNK+tgQTsxMWiZgJYm09GSKX3xC6SP7hmG34xhCtTQSJe
X-Gm-Gg: AZFdTZeKQBySjSdcfrk98Q2Xw0i7WGQ4AYOcAkRIp8bPzo2DGxCFPpXHUo0uOhgCbe8
	/rdbIxPTD4hu2LrakRMYcTfiOaqSbP27/qx/lCeh/hKuQ/GoBNYjJbachwN/EQDgmSwbHtcNaOH
	xigCU2tO2hmSeNFskL9kO8cEy9KlXA4FWm9jec8XaO7bYAaK3PrklgWTAZJDsuKV+wNYhMR5/EY
	RvpHEBTW7bcThQpK6fn+HHlNZTJksd3gWwn/Ea5+u3W6sr03hOqKbx4dKXadd6FtCnjVu2y4kEK
	pSQ19m7aphLi9CdH/Y2jYNJXy2Xin3WficILIA/0KUQwj6qdLOlc/NbHjOB4fBToRI9xeSC+pYm
	PvOBnwb8Xdh21Fu1qd5i+db6sEhDwbmPVc+RmCCoso3xRWdVAZhVlmXAVctbIFXCGAmBydzxMF5
	pAZwzYB3j4ycwe9dBYg4axOM1vJsBVRrysLf0hD/2FUExjryVqKsZ5YDJr//BLnOgKr1DRNSu8P
	LYYqeD5UaXI72ToII1DkXDTOZW2p65ZqValOf2tpPWiNSG+MXAhbzUvKmCOGCW13Rbby34KzswT
	2GePyQs/bgkHj4Y7e73ousNdMLIh2m2FYw==
X-Received: by 2002:a17:90b:50:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b41c7b6044mr32993716a91.2.1796019220271;
        Sun, 29 Nov 2026 22:13:40 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:39 -0800 (PST)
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
Subject: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
Date: Mon, 30 Nov 2026 14:13:30 +0800
Message-Id: <20261130061331.90095-2-leeonion.muyu@gmail.com>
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

config3 is validated against the mask probed from PMSEVFR_EL1, even
though it is written verbatim to PMSNEVFR_EL1. Implementations are
expected to use the same bit positions for the two registers, but the
borrowed mask also lets an invalid config pass the early check when
FEAT_INV_FILT_EVT is absent, deferring the error to the later
PMSFCR_EL1.FnE feature check.

Probe the supported filter bits of PMSNEVFR_EL1 separately and
validate config3 against its own mask. Keep a full mask when the
feature is not implemented so that any attempt to use the inverse
event filter is rejected at the earliest opportunity.

Fixes: 8d9190f00a975 ("perf: arm_spe: Add support for SPEv1.2 inverted event filtering")
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/perf/arm_spe_pmu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..0b1a088bb7c7 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -92,6 +92,7 @@ struct arm_spe_pmu {
 	u64					features;
 
 	u64					pmsevfr_res0;
+	u64					pmsnevfr_res0;
 	u16					max_record_sz;
 	u16					align;
 	struct perf_output_handle __percpu	*handle;
@@ -818,7 +819,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
+	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
 		return -EOPNOTSUPP;
 
 	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
@@ -1228,6 +1229,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
 	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
 	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
 
+	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
+		write_sysreg_s(U64_MAX, SYS_PMSNEVFR_EL1);
+		spe_pmu->pmsnevfr_res0 = ~read_sysreg_s(SYS_PMSNEVFR_EL1);
+	} else {
+		spe_pmu->pmsnevfr_res0 = U64_MAX;
+	}
+
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
 		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),
-- 
2.34.1

