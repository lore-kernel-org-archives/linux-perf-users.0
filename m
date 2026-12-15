Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306723;
	b=SngYwyR/jO78NWvRlWZDkUO/XrLdp1V5pcFtbZ4zfBCUVK8kgbkFQ+wc3UlvdSq+6W2E
	 eyx2ekrPNrhgzJR4W559pSVwbyfSaR6IKFAYpKmQ+1qa1Y2SOz/kdr3AcaH0KefX38K9a
	 KWmq5MOrjA1CH/6NQbj5x1WGpQT69niLcaj+1wn9sibLVV5mUbqFZjBMdqOxDcc7vDpdD
	 SwI6QsHGlQVtzIgna5owF3SlqAX9fODFwVYSEGJAEmHoU2Sdc6/ee/vNxr8ROsDPUq8lK
	 mqaG7hA39KOOSJF12mHNJ4GJtvr3et6g5nYqZwOZ2F4B6suXsntK6eNFdJP7kbH2gow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
	b=4pxOzoNkTStZ9lw7OLAoN2SktivodsKOG1bKLE9C26h1PMMlhI7eZ3KmeOb7hAafck9i
	 q2jstJ2t4FR10lHAXeTxfDo51PFdScxqZDV5y3tLw4BIdOELspxYtCad9/j5Zidq+VTp0
	 k6CwQEJoo2PFlJcpgc5WuETg/vWNAhgbVZyQBXd5DQu8ApmPZ65dVBJ6r/G5+3mQ0RZb6
	 Ut/MiseGgntdO9SXdzg/2f8QQ0p3yf/luLQp7rpAwnDvlkuXLJA5AVl6suuPQv+rwNjx2
	 RUn4+4l4/4+fTliuyErH7YF7UZHFaG+e6vPe8axq56H4UD45h7FzBjLRBv9PZ7/ktlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=d80t7NqH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFA1606A332
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFA1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=d80t7NqH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so359951eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306722; x=1797911522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=d80t7NqHnAmVD/RksZ8igCxFhWIGFPcr1LQB7FpJs/5sMWc59Lnh53W3Op5IrBu4q6
         TStWNH8CweebSBbwfyKkTynTWKjR3PKeKjqGpP8Bps+mFtBgm3ooB3uUmjZXkC4hCjNS
         Pc925sX+6iS3km2ZgdPtnyVb+kNrFojUM6kXs8Nel5VMC9qfZ8iQyvGarPwEUWUiuAc+
         CraaFKFwbX4MKKdUDQZC2JaZh4j857MpH7zVISvOjCOquFIPc5Lk2PcrtvKZwp6ESaMb
         uxaYpDThtodDPVitI/BDCo8ZgmE8Aa6DLE5OLGruF7t/xjvW3YDGzDF/AP3Nq//FDuv1
         /gJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306722; x=1797911522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=N9BcbFZNOya56hqXJS4rSImEvzg/0kMusH1V0EwBRXPe9wxXa8ML3LjrU22rhtRQA6
         f27PDaDbmpC/e+KwzmCnOHPN4YctXbLOlKm1o1XkQcmnk07Fx/gWEGie0z3qQiCr30Pr
         HP3fFYsa9pswE60PI3dZT7wQR5eFF90eFtdHBlVDxjVNIZwDPIZpI2D/CZPpWQgacYFg
         BLJ9rCvTy9fkObQz8xKW2OAyHc7e1v3ohU9aQFSJc9vogUOwDjHYScwrlZqudhD3BDKq
         I7m1cYTEJ8vWAxzKzPa5uxe4CEAvENGNowU68bT8yToTmBDHdqYoDYfROBdsqIO8hZYt
         jbhQ==
X-Forwarded-Encrypted: i=1; AL+hErEtVjRfMPQrg2pZCoZErC/4h7JCZaEqFP/fJtkifZlcf0/TegByGxFqgExGlOwrmoxQa7cUu11m4Y7nGTvOBr1N@vger.kernel.org
X-Gm-Message-State: AB4q+uFwWkjMt0xsxjVbRfboBS8GGs+t9X45qTjwun4PI08DGb0weup9
	K35fwQwQtqSdjOW0r0kJH2dEoPIF3zD52RmItPN1Du0wV1k51vUQKnF8d4d9H36RgfE=
X-Gm-Gg: AZFdTZcEm2qm3HMtot/I0aNTfiIg94AVMkL+XSmm2FAqc1YsNn6wm4Q47iMWSNpnN5J
	re+5iZe1dQCeSIJDXxWimL2tW6/MXKmX4UiRabG5Qxm1BeuTDBGsMPXTUni6uNteFX1209F6CEh
	/b2Bl1YLPXqiI5/0RWUBBoBAMFtejFwiWBcWX/GDK7VemeEtXezc5Iye2+lvxCE9G7IOA8CyAgP
	F8tiyF+i3kE0TiK8JmmYhTTsPGd763Ll9XsKCZyozSPnIOQ+7FzWz/NJ3gaHgWfKT/NcG14fGY6
	cnf5zr0b373QwrJR70/AthV6SwuvgLiafAoicm2lGOAVQNTIuGg7Wnyt4UN3CqRdBAOKS4pU/+3
	fmPVL0+viPtWWWewoifVp81c1m/x+j9THLv/vmD97nqvIMhozMFbjp4okOG7jnVLUiKLusEgsu2
	IIfRGOc3fb/YX/Qf/++veNkT74FsPct0yaiiwBWd0Dp1bUkfsCJ90D2+URzzM8mS8PKre8dirr7
	VQxFEkapFjGLF77eeTdWMU3gD+HF4whlhMkOLk2EeJknB4xKaMPJf2dRprc2voexDg+QrX9XIwU
	ACLf0fLiOryt7itH5AlIojXFySAgPrKba8TXUzFtEg==
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr9622435eec.24.1797306721753;
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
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
Subject: [PATCH v17 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 14 Dec 2026 19:51:54 -0800
Message-ID: <20261215035156.3008945-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261215035156.3008945-1-zong.li@sifive.com>
References: <20261215035156.3008945-1-zong.li@sifive.com>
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

Create an auxiliary device for HPM when the IOMMU supports a
hardware performance monitor.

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
 drivers/iommu/riscv/iommu.c | 58 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 63 insertions(+)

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
index fbdca69c436e..882c676ed280 100644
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
@@ -588,6 +592,46 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+static void riscv_iommu_pmu_id_free(void *data)
+{
+	ida_free(&riscv_iommu_pmu_ida, (unsigned long)data);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id, ret;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	ret = devm_add_action_or_reset(iommu->dev, riscv_iommu_pmu_id_free,
+				       (void *)(unsigned long)id);
+	if (ret)
+		return ret;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev)
+		return -ENODEV;
+
+	iommu->pmu_dev = auxdev;
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	if (!iommu->pmu_dev)
+		return;
+
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -1582,6 +1626,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1693,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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

