Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701699;
	b=vFRwhsLIEz47FN3Re7/QC0sv98FK78dBCaETWR3Ylg3K9ZL6vDbwPdilNWg3dd2HjEQE
	 gXHEO2hBD8EdpOr/gAP12d+FKRmzD/TqPButfruKykyd59sRuHkRwVt7rPd/+j2ctK7dp
	 jSlejOC4U+18IL0mnVrEPMWeE77lUE6Vk5usoX3uFxig/2ZxqiioU6FbYjVWupGg2OB0c
	 pjGvCS+D8oAqZrM+rrsPnmDCHGdiTWh2z0ENjDA271CFq85njqy4pt03ULgVddaCon0A0
	 JfJGS0KghbmzBtEiHPXwALq6BnwSaXsCDN/nY45NkolGTFF6s4AGYXJwt82q/37qYig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
	b=zlPTUv6CttaCTSfrsbIbI1IUpS2tr76SsBVPoIUHmrd/U+WDmo3Xh4y9d1+u8Ok99V5J
	 6NDlhtbz6alCK/Egickej9Y7RSL7jqeQpW6V/A1ZyPCzXigVS6+kx3BI7Lr3shZXaJwQA
	 jNenjaTpuLb8C9byp9JXrlJksA0WB3hy05qIcYbkLhbB/zvGoyOBI3jEWbn9MJ8xHCqDM
	 xz7ADBYoSPTD/fTvFa0vJ5v8MHgfn3Vt9WGwV/z+gF9TH9xbuofpWdNuBWPjliqoOG3cH
	 1h2eJVcvJGFHraLBUeEFoGlGcJWxh8XpBm2rGIRlQ/ZJ1AzXRJmPvRupQBxeb24m8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=I6DfKNQs;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29445606A697
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 07:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29445606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=I6DfKNQs
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so10437119eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 23:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798701697; x=1799306497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=I6DfKNQsdPL3yVhRqFx5fXTMco5Wr3SeW+YOBnC+TQdVbQQ6WUMBXAEZE4B5ZLhiGP
         29dtR0OTJd2QpMxDtZLSzIzL42aq2dWcJwoWw8hz5Cp9xOIYqh8NKtxH8FkTO/ql7t80
         8IsXeiyHxjh3zid86pJnM/a73pkY3ZwYHlpYWjDnIAushtYOdFlnaGwagdJNX7wyMwQR
         mLgmZMjVqdtFzqMo+r38lV4krHHbTxWqsIbHyWDkoz6f5xjH0d6U2SBqUOEN60LYzr47
         8a4X8FjSvsQ8cLFr1PISiA3xBM6lrQR5mcOhtGZHsyELB525Rflh4fNd+V8u/eqsZZjw
         aZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701697; x=1799306497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=yGF2il7vUg5djiy9VBzOL7zOf0pL18T+hM4CFFrPHeYJsUswTFzM8BgxUVQlyz+uYy
         TLVPetKFxcViI3VgODdD5P/4uNHBtF+hpi/VmTTGOSX8sBdLfBDoNezmZIj6DxznpMla
         zzlFNTpe6AhU4f+odA3NSLdCDacpvS2jGjYtyqqesqOAm20ZUrqniEvqtVirMSPYAjCC
         QtTsjQSwordbSMiWr+CFe5YW0VJ8Me8YcD22nlXLlKDqIZ8x0BPkzJDS6oYf9GYax7nz
         KQioRbw9daQPEUct0Ls6R+aSnJ9PWrHfMnSsT7dl9CNdUbJCCKmOjLdkm2iV0QylLBGm
         jOsg==
X-Forwarded-Encrypted: i=1; AL+hErF0FECrBb9Wd+Bb40zJ4KJtUQiQTovCcNPnRyB9WwW0LspR9cHB+QD2am4Gu5u2/K6nuLo1BYrjLW4f3CKnuZ96@vger.kernel.org
X-Gm-Message-State: AB4q+uHsS2VJWCraGZ75dYtFyfHmeetcglZ2hxQS52mtM0YAbwkPIqqi
	TKPoo4SmmcrGNlIQBAkxibOAYg5DzAGzncxE4rMzET4udZC6aNyWLMG6mYa6lLXfg3g=
X-Gm-Gg: AZFdTZevUbSNcmF8nVkvgguwaEk0zyKV+tCWvNoIdJiyNpOFGueTVtdp3j2HAApYHkg
	NDmlAuhPlET+D9iKqX42fNGyyopuInlrppHXLOCKIxtEebuFjqsnw77MVxTO5ll+n0pfz8+Yjtf
	b2Wrp4U0aHXiGcIX+5BHKHIkO/b2Svg0xApFEncjRuFx4x2iQ4Sf7X2whJD3F1s4yxoBrtvqrT5
	5wfSfW5lJdvkfu5lcXFqbLyhzmAX1Cqrqczjtwiz84OfrX9PBazwnVSfCeyBltAJkXVzoSleFkQ
	K6IyE1c4lXc8AIMQhdxMztCdB8qt5YADzWqPFLkH/0yoRBShFMQ2Kb74E5pGQpru6MEf6jmzaJp
	k3vyjPsJW0o64Tx9qPoqlFMUsj+hxYALXWxZK5r9Gi3b2sBf4v/UNvd1L4xI2vslXYMP7JC6pSH
	6hQWmDjHakMs8aTk4ux86cTgimUuG/amf1fQjEpPwoyd0Bb2fxdsERbrhQ+S3IDlzhBDLrSVKXM
	yDXuNOvgMhWx7U2ILn6QvincfKxinpcMNyKYuqvKNvMqJEtmK0zWFnWo4WxvjenIlZ5zFFG5Cww
	a/A0U98y/AY9vdGIYcdyvjTn3hs7p5/obxL+WrgQmndU7bAY8WQMoPToJ5kIJJ6EsWhurM2gej0
	L5PgE5svz
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38b23e5c3dfmr42143203eec.27.1798701697208;
        Wed, 30 Dec 2026 23:21:37 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm58938324eec.9.2026.12.30.23.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:21:36 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Fangyu Yu <fangyu.yu@linux.alibaba.com>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH v21 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Wed, 30 Dec 2026 23:21:30 -0800
Message-ID: <20261231072132.3408333-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261231072132.3408333-1-zong.li@sifive.com>
References: <20261231072132.3408333-1-zong.li@sifive.com>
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

Create an auxiliary device for HPM when the IOMMU supports a hardware
performance monitor.

Quiesce the HPM on every probe. A previous kernel which does not know
about the HPM can switch DDTP off and still leave ipsr.pmip latched.

Make riscv_iommu_disable() inhibit the HPM counters and clear ipsr.pmip.
Shutdown, kexec and kdump only go through it, and a latched ipsr.pmip
would otherwise interrupt the next kernel, on a vector it may share with
the queues, before any PMU driver is there to handle it.

Acked-by: Joerg Roedel <joerg.roedel@amd.com>
Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Guo Ren <guoren@kernel.org>
Reviewed-by: Yicong Yang <yang.yicong@picoheart.com>
Suggested-by: Samuel Holland <samuel.holland@sifive.com>
Signed-off-by: Zong Li <zong.li@sifive.com>
---
 drivers/iommu/riscv/Kconfig |  1 +
 drivers/iommu/riscv/iommu.c | 80 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 ++
 3 files changed, 85 insertions(+)

diff --git a/drivers/iommu/riscv/Kconfig b/drivers/iommu/riscv/Kconfig
index b86e5ab94183..8025bf0fb67f 100644
--- a/drivers/iommu/riscv/Kconfig
+++ b/drivers/iommu/riscv/Kconfig
@@ -10,6 +10,7 @@ config RISCV_IOMMU
 	select GENERIC_PT
 	select IOMMU_PT
 	select IOMMU_PT_RISCV64
+	select AUXILIARY_BUS
 	help
 	  Support for implementations of the RISC-V IOMMU architecture that
 	  complements the RISC-V MMU capabilities, providing similar address
diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
index fbdca69c436e..bb0abecc1c3d 100644
--- a/drivers/iommu/riscv/iommu.c
+++ b/drivers/iommu/riscv/iommu.c
@@ -14,6 +14,7 @@
 
 #include <linux/acpi.h>
 #include <linux/acpi_rimt.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/compiler.h>
 #include <linux/crash_dump.h>
 #include <linux/dma-map-ops.h>
@@ -49,6 +50,9 @@
 static DEFINE_IDA(riscv_iommu_pscids);
 #define RISCV_IOMMU_MAX_PSCID		(BIT(20) - 1)
 
+/* IOMMU PMU auxiliary device id allocation namespace. */
+static DEFINE_IDA(riscv_iommu_pmu_ida);
+
 /* Device resource-managed allocations */
 struct riscv_iommu_devres {
 	void *addr;
@@ -588,6 +592,59 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+
+/*
+ * Stop all counters and clear ipsr.pmip. Counters left running, or ipsr.pmip
+ * left latched, would raise performance monitoring interrupts as soon as the
+ * queue interrupts are enabled, which may share the vector, before the PMU
+ * driver (if any) is there to handle them.
+ */
+static void riscv_iommu_hpm_quiesce(struct riscv_iommu_device *iommu)
+{
+	if (!(iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM))
+		return;
+
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev) {
+		ida_free(&riscv_iommu_pmu_ida, id);
+		return -ENODEV;
+	}
+
+	iommu->pmu_dev = auxdev;
+
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	int id;
+
+	if (!iommu->pmu_dev)
+		return;
+
+	id = iommu->pmu_dev->id;
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+	ida_free(&riscv_iommu_pmu_ida, id);
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -689,6 +746,9 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/* Shutdown and kexec only go through here, so stop the HPM as well */
+	riscv_iommu_hpm_quiesce(iommu);
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1546,6 +1606,12 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 		riscv_iommu_disable(iommu);
 	}
 
+	/*
+	 * The HPM state is independent of the DDTP mode: a previous kernel can
+	 * have switched translation off and still left ipsr.pmip latched.
+	 */
+	riscv_iommu_hpm_quiesce(iommu);
+
 	/* Configure accesses to in-memory data structures for CPU-native byte order. */
 	if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN) !=
 	    !!(iommu->fctl & RISCV_IOMMU_FCTL_BE)) {
@@ -1582,6 +1648,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1715,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
 		goto err_remove_sysfs;
 	}
 
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		/*
+		 * The IOMMU is fully functional without the PMU, so keep it
+		 * operational if the HPM device cannot be created - but do not
+		 * leave the failure unreported either.
+		 */
+		rc = riscv_iommu_hpm_enable(iommu);
+		if (rc)
+			dev_warn(iommu->dev,
+				 "cannot create HPM device, PMU unavailable: %d\n",
+				 rc);
+	}
+
 	return 0;
 
 err_remove_sysfs:
diff --git a/drivers/iommu/riscv/iommu.h b/drivers/iommu/riscv/iommu.h
index 5676001548cc..7fcd79fa47c8 100644
--- a/drivers/iommu/riscv/iommu.h
+++ b/drivers/iommu/riscv/iommu.h
@@ -19,6 +19,7 @@
 #include "iommu-bits.h"
 
 struct riscv_iommu_device;
+struct auxiliary_device;
 
 struct riscv_iommu_queue {
 	atomic_t prod;				/* unbounded producer allocation index */
@@ -62,6 +63,9 @@ struct riscv_iommu_device {
 	unsigned int ddt_mode;
 	dma_addr_t ddt_phys;
 	u64 *ddt_root;
+
+	/* PMU auxiliary device; torn down explicitly before MSI teardown */
+	struct auxiliary_device *pmu_dev;
 };
 
 int riscv_iommu_init(struct riscv_iommu_device *iommu);
-- 
2.43.7

