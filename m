Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927709;
	b=XgaXKaN/8HXWVuGxRs8psqOHPMOLO1Lfp+gQ2yaptdRZNbhGBJfA8GOn2z1YKOSxSgcj
	 nxJuStlnq2U8Hw9Ny/z6iE7B5ek80JFB3fkVA6Eq2rSUUOPMP9Q2EpdbuPtHf91RrD/7N
	 iyQZtYBjgXImLkwpWgsXaWKb2XenJCjXG0aNKwZhv+tLu99iSM5yaG7qSPI73hJ5+eBZe
	 50RdPLRUpTkge4OH/Iby7nBC+7wIiKeH8AIEi3SyQ2aCn7MZ1KdarzmGTO++jsu7lCg8y
	 kzQoBKaZTaGD2o6Gf8NaT14HNigFWX2WTkc646vNZcvDiJTtrc76NqaziBvf7XDXmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
	b=JUPaUPqzx+z1/ZwMzFXgHmTMtoFjAA5aB6i/45LfpXKh6Yij3j+jUG1SdWiSvM3ZKJq7
	 VEvehJ16zi4juMjoTN+X+sZTcjNcZLUt09TUqaJyiR2xEZBmwt/uCkisCZJoEJKF+xt80
	 D0D0SygdJ75KBByln/SCy/nHihH9TF+Wqyd5V8XS6FCmWnq0T5us4OT3nOfgQkSIM4yqy
	 t8UieqNdARoN2F108uYK04h/+PbfwVWpvE4N2fcTyUOGmnB2Bu38I2V9UpHUVgM2IjEEj
	 GccqxrhlgIeTXYqgdCqPgkZJ/x9zGyzp5FB8OBWMTYyV94BYK7IcTFnBWAFxbBQ9VJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDNlbTuI;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA25606A333
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 08:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA25606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDNlbTuI
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b271e573adso256276b3a.2
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 00:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927708; x=1798532508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
        b=eDNlbTuIR/4qWKATKKiA5E2jx6B0+B5VKSgjdCy8e0+kgV+fr3nRWLml5l9JAYP85R
         L7Xgqu+tfA2Pa+rH/XEB/RT6Stz/SSA+XecPAlANvc3+u+1viMio6nPPvjALUx0ZjB9e
         1MsyHIb+tEJt5q+jg/zZMko89kHentWcFbg5MjwbOVX7gBNeFVq4HuuCNrsMaMZyYz2R
         9rGNSjdZLkMgqO1eeunXGSOhl0jeZ6Kp/h/xGsN7s5S4kEIHpIGCEqEwprnWKdnL0nU/
         D2i2yiq6cEz5EZcysLBjFlfcCvMp3u681LHwCXD5haaugLMYMeDhHND+V7bJyEVo7zhJ
         pBKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927708; x=1798532508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
        b=RfLWjQwMEPle8u+T9EpY+txx6sMlG006SfF0duizClUg7QqzSmtZ2TKZTJmvZfkTM8
         byDSSasMO635nMNIu9iWcON3n9QXav5o7cjLqpfS81l1GL90AliZIP6NtofZtH/Ti4v7
         iy0uytLqKHXOTlbKSk8ppzsdjlYldyO2BcPMdbiNb5VoZiPANX13crSMUW4l7waLDNT4
         rcoiafM/+GRsuKS5vQSWkxCU/+dq+8tfUFA1uNGPg/7gEJT2QgHxWSWQS7FfLiVUEqlj
         LArz+X/P6D8AVz6XsWVAJ/xnd2aT4aJ7RHanjKQqEtKoyvfJ+YnUttkCqq+KeVpIAbHr
         WdKw==
X-Forwarded-Encrypted: i=1; AL+hErG4gZNKQ3gliUYGn74nmx/HOFsqXQgl+9XjSg7zHX/1xI2IxUgGyK2eeyqAFAx0Eukoo6pUMOFo55JwgpiO9wLg@vger.kernel.org
X-Gm-Message-State: AB4q+uHX5fsh9KGhhEKbIaliniojj2nmT9MAZkZthQqISsFkDBhUG39m
	GDdODoxa6RwzWWRZw9lJaHGLLaQ0jEGXmIZVMzmbrrsD0QMCq2ZrymGm
X-Gm-Gg: AZFdTZeo5B7C+UtJb+RNbfHtQbfhREYAqpFv8VPp3ZT8xdP77ka0mXfQGkYdAwNl+d1
	7EwVi31DOMpMH1GRwrNdoDVkpeFly8LfBVfEdXH0/oIBMmo1KTxgCxT+Fy84VwspEADQZlHn5bf
	kwW3ni/nJcu2VKwzItc6DLT45w9Ji4MMzoGB5bUr/3QfdX4loOmBfL2y6mowB6s8rfm9RaeeF+P
	x1CW9kyW7fXGSbLENyWqr7nP9VT83JIj8dDkxtK/aQvgvW7V6WRHxSX2tq/3WWgkQe7x7uQUAxm
	Ar9H38GWtIBWbWuhyDD83NE+8o7UnWa3TnXnqzYuIdsL+DrkqjlDfqp9/F0C0ryROED7AYo/d8+
	Y9YL1xygXBZjeDnXRi1IGe9LRfXGdxO8bxYZdQUHiph0qqlZTCaQqBLh7Ktk3xUTdLb3G9qUSKk
	CWZpEZgeGF7I0at5NxmJZAQNqPIhZLxKRb3qaT9tWxh8gVjbJQM5dzYwD7rBnALO7Ea+Xrccy0l
	oe3RXV7z/bi/9pTe2NhDK+AIGB1j9R8YXovKwfvtMdbDb5XRDjoU4cNvyUKGB/20EfhxWbyKwIE
	Zaq2OgAwlS2WF4638NwzNeT4LS75NXw/jXlaeUEv/COdNNj7OO2wVYumJh/wF3sp2Gn75fLV9Eh
	1QiKaM/kQpSQx84HWZpO/hp1dWl7fsR+QpXD3
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr1257183b3a.54.1797927708266;
        Tue, 22 Dec 2026 00:21:48 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm7584514b3a.41.2026.12.22.00.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:21:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Frank Li <Frank.li@nxp.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH] perf: imx9_perf: Check ida_alloc() result
Date: Tue, 22 Dec 2026 08:21:38 +0000
Message-ID: <20261222082138.2240-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ida_alloc() returns a negative errno on failure. ddr_perf_probe()
stores the result directly in pmu->id and keeps initializing the PMU.

If the allocation fails, the driver can create a name such as
"imx9_ddr-12" and try to register a PMU without owning an ID. Check
the allocation result before assigning pmu->id and return the error
immediately, matching the pattern used by the i.MX8 DDR PMU driver.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

 drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index 739c6567cd..2fc4d35009 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu);
 
-	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
+	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	pmu->id = ret;
 	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
 	if (!name) {
 		ret = -ENOMEM;
