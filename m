Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346004;
	b=XScArsQ1P8GTKUbXxMKpSMJ9qQA530HUVq0sSVtUY7N1lncc4M1kpBi3z5wQ+79dHiHO
	 gb7vh5nUEJQ/Dr2RPe8S7d5dvHLAbh2YFr4RmeEmOJcXusBVpp8u7/eqeJ6dgCeGQ4Abu
	 ly1D/tq7Ng7Eg95NBrkfrE6ZybbC766mTeM3VoGb/PAwFrai/0WF4NquGGGCvYPSLF9aF
	 PSpdS1A4PdVNu/+L1Qg7xeuNCIPNFHpAT6+sLjT0TFPUDoD6VHBH511hp5id9zepoHR/j
	 WHDZw5z9IEgUrMsn8+/gk+oBdUGNwS8nL6zLLwd2LZvg5kMXsgVpjl4EQbfdKSr+a1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
	b=Uh1G9IqdTYdo30ZOvGQFSZ0qXahDGOPLA6zdMH9vEBasGXoTIGicrnUSI8PNqKkpKHNI
	 3Ls+nB2Kl/PnTFeptlp1dwTnOwmcRb+O20Dd1xD2pk01K9vgSXwsgQfwyIBs58ngmcpDY
	 kB32QpbcHZU3SjWiscDzJLLyzM9L1Ley/M3umKekNYSW4VY/IWXu2fcAZyy+E2zK4ZFGn
	 fL0k3BBNeIHufLQAA+2WpBfu6HXbNUE5IJDDSUJlRY9gjOBRQIQvBcZpSJpLpFH62XIK5
	 Frht8xy8vaNrkDffKly4lZvvRDQHnxTXwHPHyK9KvqJuxzjFiZBHVTpJlKxv/JYxkkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zzoEIa/S";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1B7606A332
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzoEIa/S
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04b676219so3194505ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346003; x=1796950803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=zzoEIa/S/I9gPUrz2mzmw1YI2vZBi4p+ZdiidJxL7XEkRvJovKrCOjj6Ws/SyClbHT
         I4lkjv2UxaQ7zpqfAOi+399ZbxiaXk+17ITi/r/2SeLRcbXkt6LTqoGgjK+bN+ximNsz
         N5gBEktPerppysiQCo4B/ffQKIB+Lgf6wWqb9ygXCOUdESDf1Hr2BhYT6Ktla8qe9FQ7
         7IGqL5MGzTlsKWn7W9Ce9glAko3EBTw+lFdj9esIL7pOMhcHOv9nde9gek6R8xdOvnLJ
         8GULoY+HDttbqYmRluF+EB5NUuScw36e6S24sisw+yDR3Ga4X+roZMP4k+HleH1T3tW9
         OAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346003; x=1796950803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=LnG7pKmM7DaO/NrO+vHoYYCjQLF4IZXeRZLPJVQ942uPGJvw5rfPVSkY72gwHlLfEF
         1gigHye/I0At6cXEmghMMe2/iXzhlpLpUa5cZKnHMjObm+rQcF9VVJb5MX1JXtgXOAl+
         WzVXssk+eNYeMsV6+H37Q1mkparz8HTrUwiTPK/hMJHzOy9zwKGBFPibrP36AVAefInU
         LAptGfTkNQC0k6bjfJWcC5Iw5PYdj7Vr5Ob44ltE9aFqrLx4Knz/Dgvx39waRss2n/0x
         VnPwINeYLR5jYQXANfrY/4xsPSnFcUbnSg8YqD02su2iyalMh/LGzFvfvuOLiuO5w/Zm
         NR4w==
X-Forwarded-Encrypted: i=1; AL+hErEGSzqb8USg6jTFyFQgN0bF4OPl+Xm/jIG3J4vysVr9MhzrC3PMUQjj353wteW5dpJThT0yHK35nPHikEiQv1t4@vger.kernel.org
X-Gm-Message-State: APuU4Z8c//W+DIHo5mLq4GdJSPG/XP/Sss4jJZ2jKnLzKve3R+G4bgCq
	8uFgO8wnwJmLUu0Mau3jHT/MxtOX/iQy2Zhl8jVzCkashtRvTkrLSNdQ
X-Gm-Gg: AZFdTZf6baQ5ueIQvgvVufNh25wdw95bXiSg66XONW501kTr+tTqWgsLe4X8deUTMS3
	+w/+K9fFbu7rGrw9Pthn5okJ9kZN6HvucGjVU2mauNSqJ/fJuN1Gx1oZVOdP6YQglPsvO+adJM6
	LrhVkxyw592wRigEiQYv73ZEs9QOBY0u8XhyEy+b2MABE5iUXweo0wMbkKLRSyo48QAB6AJ4EoB
	ZlNYDaTUhNEGJ/LvollPmOlqbnBRijKx9w8QrN8aRhah85HJpaMD2XTICSd4pQXJjfP/ctVMfhJ
	bXTaI9aPARmlRKNKu0U3CCYmMJHr3gvFC65dztGO81mP95OrQdamd/EUBnX1ucdQgVdswssYrWu
	Klpbhrnsp9qNBuT57gupHXT9cXs2uGvQoaSPQ85t8ZOZFe5LtMmhkn61RqgMLlFGW8w/oVsk45N
	eNVXexAOanmAsBHFC6tNqHKPHORfuDX2ef/WosRtyb9etfGjgyYTx4LVm8QyrVi7Tg/xS5unDyR
	JFMyESUmrc3/3lsaM8Jrvy09Cj8V/bGpeboEvLXf+hFofeIP+1p/vAkXqK6L6cHcGCWFdoZ7De+
	qc3xUorowjLvY43HxMmSd0Mz9uALdqeYzHd5cg==
X-Received: by 2002:a17:902:f549:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f1ba22372bmr2668695ad.58.1796346003399;
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Fri,  4 Dec 2026 08:59:02 +0800
Message-ID: <20261204005905.29740-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..b19dccb1a9 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3

