Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598408;
	b=EL5msa67gYG4WopVtkc42tidwGMJxSYsXX0zfXpJcEdocuUHHiBPjemFswEQEmr/DvZw
	 +uj8Y9QKebZJXv6X74u3/soLkzjhCt0qsFWeR++c8gZ3ssyKADizRyQrB3q91p2lYPbnr
	 bSdWCz1UmAzt9XbaUvyC9HE4WOXFstDoRl/1H+JXU/fgscHyVJWF/jHraDRL25koPf6h6
	 27d917tl/5l5O6e9ghfBY8rvFQ117hEIOisICSSZb5aT4XMfPn7AXDztMrulQRcWRO+B+
	 H3k2h2cGhzwVAPrTeXI71cB+Pbbif9jO1fJTA4/nAj7dIqSWq/FrMiIexQS7wtV16wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
	b=a0JzCTL9OMhS8H0XvTuSWs1tVJuljvIht4G3WPaeHTskVNc5r3VTVc4dzGAdO7JHDMS4
	 G0Zs1dgcCRXDySIsZCOjU+IFcbD/da0LYg78CtMk+qespAMN9nEWtg2jjgzBqvBlgM3VL
	 SBJDZEJrdXyJiDjXCWJmQCPAiFmdGlPWWVwRpqPFgMENUNZnN8OB6+q7qWVB8tNVlBJnW
	 z4TCK4sH8UqmeGkEyuaiWBTPObKLhLJiN1v7J7hjnw3VgBNKRIgc1jUkoBr9SE924SiuI
	 j+f9rHFsllPgb+4RbSnUuICeK6/Qv2uaiyfTGuBeE4azjYXAB540fBtv/mACUqrguBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i8YJWScB;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E6D606A68D
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E6D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i8YJWScB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12757183eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598407; x=1799203207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=i8YJWScBiC7cVzW9y4Ypw1ITwacS7TOMgM8omHz5Br4vCzN1YwgVRqD7idaBFY+z+A
         SDt9GfUI2yoLZK7jTXz/3oLoh1K4d75ZzEFZ3DdoNQ/55jIGqcKaXW/VgtyG2Sq2NQCk
         7j+YrGHccB7OaIC/3bOoNVrdEYtQwIA0Xal9qCzlA5oZYOtCTF8qUGTnG+eN/2T7riPq
         kfgtKfSJxcG1l2BsF1+q6HgkLMg9XsraQuUhZYvROO/F1MZXB6Ivjbpseyr3A/YUsG/+
         03iiZREb+YlEf78Vb1YPmN8W4szBjJN3O1VetlsUvBefSvDs9hkz2uskgpXcizNx9pCo
         VQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598407; x=1799203207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=hQWeacIZhMbwlW57k3Y28jSspx2u/3E6ZzrA7qZxHVi4e0OTQ0QUHcSMk/IlPbFYJ6
         dNhsc5NItdlDYQGIiU/a3/ilNfEmTGfo3O+AgDn7dNntV7b6O1zV6KI5lt+ha4n6625Q
         nQuHuoS6rkUF1wWIIRvZDhx0uKmMU/wOjXNqjl2tm2sTBrDtoQ0H4wjjmf+KamAgSS0W
         XUf2lGbJNR4jGsXo2vdJ/ynHUtRJVApjI8pmBLEM1/cG203QH0+XlqeJU9GxNJunST3E
         g+rmq8ryoQa19ztC6SvvdcaRWD8Qp0WV0K3OQ9YFFrPSL8GWxx2aSaHDcwypPStnzmeE
         EayA==
X-Forwarded-Encrypted: i=1; AL+hErGY0qQYoL8P6fuQB5Ya37Ot4yLcNDu+BaRwfuvRF5RaHFWw4yt5knR1JrBzkPPVa7qFSOFDxg027p7petx38I86@vger.kernel.org
X-Gm-Message-State: AB4q+uF0jFn22cyxArEnNmJh6gjf5LnnfxtXIJcXLzqh34yMu5wVSBnT
	tgMdKj8WZatxfQKs+lejHopyPSmmmVyUz8CRCtJMrgI+QeRnjq1Iz/8a/H3lcrfbtjc=
X-Gm-Gg: AZFdTZc4Mq+vrLsNKX7IZi5ip3mlIXToC5Ej5Vj5N2N2chr/wsNv6e8Mb1A1lKdJMTV
	plJXWPDLV/VG3gEumA3RT7NEX9buEsnnoZ71/vW2VGeUh98eJOGeawGPa5kmXNvs9MLjJpQqxBu
	ZNmHY1EVVYs/cUVKqJanWJuAZymrebKUlw7PFNaKIAEWsBIIncaJCxpFE3MvsnLxR2kWdJBfbEI
	/ewme5CpqI5B9fB8CFTOZXpGxOyZpgNqsBrgNx6uEPsEq4VQLi7cGvqrT4PuaJoWYI7dgHhYJ4n
	LQ18shKgSKl9b/L8UOKDcCZPy2Rwdr/GKaHRIheC6uXDYnUGcRZfH6JatpVZwtMWNfIvjA6EvEv
	SsaCHeVgpmi1Ok0by7bRy7047uedZX2DFCau7plSoB5Y2VCl+HDQugrovrSQ2e4zml3wm3h/Q0/
	pMW5TLnHevTfM1GiG0jnpgrB+omnGeNUKSevHpp3wQst7ifGIxRDBvNRnTeQZBhYuDeNgsVVQB4
	/WJ/UZbQEpk0yy7r4nTdATzsb/Vyph7dfIHdNnQLEXVcVb2Yozk/DhqYKO7Q5dxHMx5I2Rkp2Yf
	nIsyKq8XVz8Fvnmyb5ejU54c6yJ/Dm+DVh425tt2mn9x9IUjNr/U2Rs8SnDvGRY=
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr32069456eec.16.1798598406736;
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v20 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Tue, 29 Dec 2026 18:39:58 -0800
Message-ID: <20261230023959.2339566-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261230023959.2339566-1-zong.li@sifive.com>
References: <20261230023959.2339566-1-zong.li@sifive.com>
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

