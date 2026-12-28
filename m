Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429268;
	b=D+nOq8W4d+yH/WczPKKtWlCyXe70WwODIqUkLgjjnQ3shdq7CI/CAV+tU5N9+NbrX/eY
	 DnjRO68UIAdNsS2mHLjEUsH/OxFhTKM9SUndTP3u0RCg1WNwJx2DNgXM7ePQp+mtiiKGH
	 pYrE0TDjzVr/doiHpBoXB9ZoHx0GfpWjQ/+vPgTcnb0oboOR6FADuMJRRPuoOY9Bz5w0s
	 HM2/3/47WDB4kgLd4JEIBWZlfnL28c2EDaJcmefguzPs/6b7R5GrEY1SxNOPNaCvwW3ar
	 ob6ZhHeFeMiakkMCL9kvx9YPw8hLzY3ufrIgsAfKBNpcgfxJmHRnV6EptvjyJztSHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dOq+hFRoDuJZfNYt4M/Up5Fbxe2DDu4GUrSEYqC5RBw=;
	b=Svz86h/GLAge4F71k20TQBA4x1wnaCUWAMSEKsGoLC5xJ1G7S7f8QE8Z+6xrwGiSGwla
	 XHIA3eq8zmldvAh8l1F2cUJa/AY4I8cxj4rgwDBKhWhJUnic6WtUEfvp0tdzLwRva/MBg
	 xj5F1OLeNXCdtdkzC1jt8Qo0WAkGRB7cSQ+iOcsTl+WBfwlUqgwEhA8CnyQOB7zQjKpum
	 gGTDz7F2NCDTZDIKZpf8CK5SOZe42mRrttFKiWUmY7AghO7qZyC8GCQTw708OXgH6ac0m
	 HA97XPj3pDJ6uQX3v3zdYsSi9m7HUEr5DFaGGHEBGPqGIHUE78MgFS26pylYYfcXl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=O4kguH1W;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C55F606A693
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 03:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C55F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=O4kguH1W
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1d6231bbce7so3170863c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 19:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798429266; x=1799034066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOq+hFRoDuJZfNYt4M/Up5Fbxe2DDu4GUrSEYqC5RBw=;
        b=O4kguH1W9wF7+eIBSNcuY1ndVyn3E7J9DSWxmcuOJ9kVc0J5plkkwCSC3+Zg426YVk
         urxU1iKKAhlIzehTn/0aTbWMZ4J23jehgwJB5AKWG8dy364asbPkUuBwdadG35q2gerz
         XrJRS9/uE1twsAFiBscwHIcw9K8pkzK82Y/GZeW28YcI3nyprbsDAr+ObJq4AmWgCnFL
         1dU2Melr8cdMz3RgpyPg9HZVC15KMnBj4kKXXQqPK1+nKFuQdZaYQiB9RfqQMzqXhV+B
         xCifKo/n4JF5UNjpT3qAqFkJHZ+eXLUxieyuKL8Bs9oN2GkIM8DK/DldJOF7dF/0Svd/
         7p3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429266; x=1799034066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dOq+hFRoDuJZfNYt4M/Up5Fbxe2DDu4GUrSEYqC5RBw=;
        b=dFqMW3fPKyB0RM4y9gpVkPkxBxdn8edmCXMh4ojyALU26Fr2Mg9I7h/n5sN7wMvQs1
         iNv/xFWDHGNRuRCDnXNHnUdgMQ1WxmTGPxIxh1qMrnxK2IrKiwTI73UzhIt6r2igiraN
         JjmN/L+UMshQD6JQer69uPN50WfZabYbJ+berUB6+/8aX+L/JV0gULAYIojEwC+++g0c
         /y2g4AeR4sJWz6AJ9TEKSuchsBCfy1uqZzl525eVD47PIDPy3zLMLPs0tODGf+hcPlD/
         TeRcRvI5soO6DE/cnG8XBlFjVaDZG0WqFqYQ+71nIj9+ZUyFrjmjQTm2dTWgvl5cQqOz
         bx0Q==
X-Forwarded-Encrypted: i=1; AL+hErGIeP+uQs8DEi8g2SvkFrjIK5aOEjE06jzqjRhVYqwkh5DWab3DG0eLHLrAsKz1yN23mgE5+uVoMmSqkS6yU0Af@vger.kernel.org
X-Gm-Message-State: AB4q+uGA+RRpT9LcMJ4v3dPeKn8qJDHq9SsrsqID1eeoTUlG8FYMAqP6
	JYVJjX8UKSkzw4tSdJq5izv+we6jdP2Qp3+hARQ559jZdQ6V+2pndwylrP/ZGeROuvA=
X-Gm-Gg: AZFdTZcjTui8zUtOeQxRzuQ3lLywEVxbsGcB6xI+/ffPAw9p20k5E9jv2IX/Qn/jvgk
	cscG/Ry/H/qRzl5+PzvNIbrWTx16Z5iEC4joVVgIPCqwy/z/u0iXUmHeSqZLKfu3IzRWwheif9z
	HMTL2qazd4SWb7MhZCCunMO7NNVZJFCCICuO4kgoh6E2Lvm3jt8MNzTUoXB+9YIHmldI0FcHiWN
	mVjTy9H/0C8zJO+O7U/bTdYolIx3qLCnoyTetI8RjZW4AQNEvt8khowQEoJUddSUckmmtQJQn/s
	xcGjRSIpEcDjS4+4Bh0Fjmk4qPA1hOYKEzxizQTrzot3wcPJ630PDQvgxRPwXQyelo4ByYR41Ac
	1X9wPty2/HD57ENKSQwCbVh4ds6MuqUWwC/V2JUI4OIq1tM26exDkV49dhd00Xcy0HxiYdQeYxe
	8cbg01ztFpn4lZt58I/VW6rwEAXZrS9ukIFlZgpSM2lyeNo97eQK/9XybZhyuVcQQBgXdlAC3Gs
	6m/WpxvgGcMYu1c/V1RygWZAKVJUKEBUpM9TF1LEjhZkMQVyxDqzZ42WId3lTQCA6g+V1ozACfw
	LnQj5t/I0d1O906R8ZYdrCNgZDsjui47ICo9++1TrgB4DNSsond4n2LnuZ2K1B8=
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr18949997c88.9.1798429266193;
        Sun, 27 Dec 2026 19:41:06 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm68811164c88.2.2026.12.27.19.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:41:05 -0800 (PST)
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
Subject: [PATCH v19 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Sun, 27 Dec 2026 19:40:59 -0800
Message-ID: <20261228034100.3734698-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261228034100.3734698-1-zong.li@sifive.com>
References: <20261228034100.3734698-1-zong.li@sifive.com>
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

Move the code from riscv_iommu_disable() into a helper to share it.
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

