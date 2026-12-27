Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383721;
	b=Wc0xNDk5NXYlWn/YLOpfof4f3D7gZVk2V8vTFh69Ugr43VQ5HupyWu16s7eUPJ0tXKxF
	 Tl9XLt617u8mWfgReC2pHdvsBvH5DGQg5GHQ9t9E4p8BSVLx6K2itoYo/2m/K8FGe+VHl
	 t8qcDLKXQgM9t6Jo6JLNcN921KZaagsnIxK9v3ea2QqBUOmWHd5AVV7G624EqFBT+kLXK
	 +7GE7NGZt7aUKfnWpCM4Esx4udLgTTXpOe0VOT2tq1a503FIfHnjXp80L3lK+3gAc8fQC
	 M5UMX6fmf93l3CWRBHa0DBkrQ+yLgZFkOMsiUL9a68gXAFU5IzPSaSeQ+vckme95CZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
	b=XBjgbn8xTIZDZfTzf39hpH4uhHIZODrl2uIhQ6afQ4o3zcRkDHSSK5v1s/7+9FQH79JX
	 n/iDfoDTQTx8vSsLtzXCt0ElEox3VRS6ezOTE8Uv1qsg27NhJpD1ZKNGwJwSJZvwiIlTR
	 qO9r4FBo+l92ueCFG8B+uY+t9PvE2gMAC24TBY3ZHQ5t0P//Qfy1LLmesmYvAiAhQLR8P
	 gLedPaf1VqXUdEejHMV2l7279ED6ySlaDpZXsAFOfiaFaldJnYch4vE4KPAxmiO5sriDR
	 qljpB6HZVZMJ/Eed4xWOGBM+XAFhTmNH1CkAE22VdO44gSnvO2BxMrylF35KGOQUpcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obHvL0Cp;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB208606A31F
	for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 15:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB208606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obHvL0Cp
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f717c964faso37086085ad.2
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383720; x=1798988520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
        b=obHvL0CpXaDwcJjUNO36pLss45iMeXoVMF9fmRm+QFlFS6QSTm5qDwiRQctwmuQkYn
         cIbz1PexaTU/P9RBakIg60bDqTpk/+Az0PO1BOPXY8PXBXwNNMXpo9FiGc8+PNHHjGkC
         oh7FCJKjLprUkbq5AVlbY6nrtQvCqHLw7DGL97qvc4+3mImjK01ZwQLNqwNC9zIuCzSR
         uj5TLtFNrpxkJsq6rt2MwfQp60L/nu3ZnK3dW+DQOrWz9K0o7m6qWTD0Gay6BhTuL5hb
         7SwvsnOg1VEx0bYsCFPOEU9iPQ2NlWekBREFrKzTqtkweIbANscFfc/F0I1TTej1DO3k
         wBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383720; x=1798988520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
        b=C8MII577VIVxA+MqkqZqBCVjl+RjxDC4evIS1IaUYOAxilHwOVCNXQQjm+5RH/+YZP
         1ZJZKk6Qxrj4vmWBZjLzYSc+keNJE4XtJV3XTXR357bBfMjBYK0deNKqYEEnIzEOAXW0
         NwbUSt84J/Nw2SL2JhUbQIYYfKajqO+aUyfrTIi0q8EL5GmJFBH+uhu3TkvqMMrQwMns
         2K2ZQ4V7NMo4TVd5dwQKpyHQsiZqXt6423MnbtD8m1amNXAUgUhugBYlbaUxgwGFgEP+
         V/uBzORD4JM1FhMzLTdl0wJOrqfhp9krybh6mA8t+blYI8llkz9dxhil2vGc+sRFGU1q
         8Ohg==
X-Forwarded-Encrypted: i=1; AL+hErG0BZpJxeB4MLxjbORpu+MSYvdujtdMiI32fb4Gb2hmEFpj7mWeRUIXFKdzubIFo88qnLgdjP7J/ciYhREfALpl@vger.kernel.org
X-Gm-Message-State: AB4q+uFB2nWwyD7sLEATia3ToGrN15A0rG3FooUnDvHUDVrh8qRxWRg8
	NsUTmK1WYHNZUy0TAXGR/xBICpcfdYJLkYRb6cwDtZOipV3XGPUU+P09
X-Gm-Gg: AZFdTZcqOuTTbZVLzKbJEjoS0dYkAAHo3jyUsYo68OdRmPTuNV5KVcieOFfD8kkvjIH
	erMl3iz5oaXxKXZjGgEDp3UcAsCjBqxR98zS6P6lwtzyNILL8QlhwmwmwIuVJ9TFeZCBMXnD4CO
	fpn+3702p3wqjojXpKznEAYJSwVEmSBgh21pb1VaTS7o+xOL0ZlaTDMLCOK2vuvAqmHkLqznU3X
	/fKGdWdYRfvnKjj8zU8QvYrtSxbvHvvyUMRnF9TYDh+bPqVdg9h65GYfrvyAJlSbqTQ4ipSL5IG
	up9xv3tMEf8a4RXlvzA8J8J1a6hrAgi57g5TvFk356S9kznOtWbxkohlB78FK5GleG8bwT51wjR
	uuQ2Jrl8iQI6E3Zufan8DBgnXdip+D7Gemgw2FnpEX2U++CH9z0dwj2FJuZ7hcLNQr8EESqEeMr
	zqleNjUTQkGD+fNIuNU8fvbVRGmTWYIfmn1jMVWVvkbjTw9BsqTiINHVrsevO99VXkwmYWkPK7e
	26x0/7rU9iYIaadBI+zGOVewLnx4rZlQtILy4Zm6GBr717VMgeuXhDgHIzO7U6S3hLeBJJ5GqzJ
	Rq1rcgkd2XpcgprVZf2OPsA871Z9F08xDUB+aXmMgChVuQ==
X-Received: by 2002:a17:903:19e5:b0:2f7:273a:1420 with SMTP id d9443c01a7336-2f772382427mr158774975ad.51.1798383720112;
        Sun, 27 Dec 2026 07:02:00 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm164838415ad.67.2026.12.27.07.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:01:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Shuai Xue <xueshuai@linux.alibaba.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Hongbo Yao <yaohongbo@linux.alibaba.com>,
	Neng Chen <nengchen@linux.alibaba.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: alibaba_uncore_drw: Fix shared IRQ use-after-free on error and remove
Date: Sun, 27 Dec 2026 22:01:51 +0700
Message-Id: <20261227150151.783506-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

__ali_drw_pmu_init_irq() allocates a reference-counted struct
ali_drw_pmu_irq shared across PMU instances, but registers the shared
interrupt with devm_request_irq() tied to the first platform device and
never calls free_irq() before kfree(irq):

- If irq_set_affinity_hint() or cpuhp_state_add_instance_nocalls() fails,
  the error path jumps to out_free and frees irq while the shared IRQ
  handler is still registered (and leaves the affinity hint set on cpuhp
  failure).
- On device removal, ali_drw_pmu_uninit_irq() calls kfree(irq) before
  devres releases the IRQ, leaving ali_drw_pmu_isr() with a dangling
  dev_id pointer. If multiple PMUs share the same IRQ, unbinding the
  first device also frees the IRQ while remaining PMUs still rely on it,
  and list_del_rcu() is not followed by synchronize_rcu() before the
  PMU is torn down.
- irq->irq_num is assigned after cpuhp_state_add_instance_nocalls(),
  exposing a zero irq_num if ali_drw_pmu_offline_cpu() runs concurrently,
  and ali_drw_pmu_uninit_irq() clears the affinity hint before removing
  the cpuhp instance.

Switch to explicit request_irq()/free_irq() tied to irq->refcount using
the static driver name, initialize irq->irq_num before requesting the
IRQ, unwind the affinity hint and IRQ on init error paths, remove the
cpuhp instance before clearing the affinity hint and freeing the IRQ on
teardown, and call synchronize_rcu() after list_del_rcu() when other
PMUs still hold a reference.

Fixes: cf7b61073e45 ("drivers/perf: add DDR Sub-System Driveway PMU driver for Yitian 710 SoC")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/perf/alibaba_uncore_drw_pmu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/alibaba_uncore_drw_pmu.c b/drivers/perf/alibaba_uncore_drw_pmu.c
index fc934bccf4a6..0a41646c928e 100644
--- a/drivers/perf/alibaba_uncore_drw_pmu.c
+++ b/drivers/perf/alibaba_uncore_drw_pmu.c
@@ -419,8 +419,7 @@ static irqreturn_t ali_drw_pmu_isr(int irq_num, void *data)
 	return ret;
 }
 
-static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
-						      *pdev, int irq_num)
+static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(int irq_num)
 {
 	int ret;
 	struct ali_drw_pmu_irq *irq;
@@ -439,6 +438,7 @@ static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
 
 	/* Pick one CPU to be the preferred one to use */
 	irq->cpu = smp_processor_id();
+	irq->irq_num = irq_num;
 	refcount_set(&irq->refcount, 1);
 
 	/*
@@ -447,25 +447,28 @@ static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
 	 * successfully, add IRQF_SHARED flag. Howerer, PMU interrupt should not
 	 * share with other component.
 	 */
-	ret = devm_request_irq(&pdev->dev, irq_num, ali_drw_pmu_isr,
-			       IRQF_SHARED, dev_name(&pdev->dev), irq);
+	ret = request_irq(irq_num, ali_drw_pmu_isr, IRQF_SHARED,
+			  ALI_DRW_DRVNAME, irq);
 	if (ret < 0)
 		goto out_free;
 
 	ret = irq_set_affinity_hint(irq_num, cpumask_of(irq->cpu));
 	if (ret)
-		goto out_free;
+		goto out_free_irq;
 
 	ret = cpuhp_state_add_instance_nocalls(ali_drw_cpuhp_state_num,
 					     &irq->node);
 	if (ret)
-		goto out_free;
+		goto out_clear_affinity;
 
-	irq->irq_num = irq_num;
 	list_add(&irq->irqs_node, &ali_drw_pmu_irqs);
 
 	return irq;
 
+out_clear_affinity:
+	WARN_ON(irq_set_affinity_hint(irq_num, NULL));
+out_free_irq:
+	free_irq(irq_num, irq);
 out_free:
 	kfree(irq);
 	return ERR_PTR(ret);
@@ -483,7 +486,7 @@ static int ali_drw_pmu_init_irq(struct ali_drw_pmu *drw_pmu,
 		return irq_num;
 
 	mutex_lock(&ali_drw_pmu_irqs_lock);
-	irq = __ali_drw_pmu_init_irq(pdev, irq_num);
+	irq = __ali_drw_pmu_init_irq(irq_num);
 	mutex_unlock(&ali_drw_pmu_irqs_lock);
 
 	if (IS_ERR(irq))
@@ -507,15 +510,17 @@ static void ali_drw_pmu_uninit_irq(struct ali_drw_pmu *drw_pmu)
 
 	if (!refcount_dec_and_test(&irq->refcount)) {
 		mutex_unlock(&ali_drw_pmu_irqs_lock);
+		synchronize_rcu();
 		return;
 	}
 
 	list_del(&irq->irqs_node);
 	mutex_unlock(&ali_drw_pmu_irqs_lock);
 
-	WARN_ON(irq_set_affinity_hint(irq->irq_num, NULL));
 	cpuhp_state_remove_instance_nocalls(ali_drw_cpuhp_state_num,
 					    &irq->node);
+	WARN_ON(irq_set_affinity_hint(irq->irq_num, NULL));
+	free_irq(irq->irq_num, irq);
 	kfree(irq);
 }
 
-- 
2.25.1

