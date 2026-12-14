Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278764;
	b=ecsE4thgqSIEsoxXkezIlGj44T55Ld9jTpi9LyDJMPMnNvQ/v2QYZkiWK5Ia7WpLPAgH
	 7/fkFQSpYuU4GQWCeX9E6VrAB+RGdKls0Cdtz2ev0/dCF0Cfb1DNxvGfLOSTjJFZcCoSV
	 L9W6u+ymORdKbRpJsUY9cuVZKDYskr29soUKYPgaX8zIhY/pfHaIuSU819HJWHVtJMTAG
	 xi4vg9yJCY0thxUcEn7w46nkTpZm8pe3f3ew9m3la+8hIldaXFRD8hP8avfoOf7JiHV/8
	 rEm9uNenAdWAHRiDH/KMwg7gOGy+S2/8YvzUjnnXyBFV9yB5UqLQ4AllPmtsMx8U5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
	b=pKsqelQ9SGHbxmCWmExg3J/uB8nvi5ueuiYJ11VD3fqtjAq77GmsCzcwfenr6wOtE+CD
	 pAkBNJXwEmtHlMceov5TRAQviJiFcWU2S3ibzz9ZgFPrufnYwyBByv+X59oMyYCnbTIVk
	 wPiRjFRTGP1kGdsiUVkGvCnIH9nC9j2gwnKusNf2BETtFTeQvK/d2ChxpQfATbu1PmuYV
	 Bl5t6JQt7WGdUcWf2bdocomKvFURCz36CiJBB4739euMW2YvMi+m5zrexjXrDsa/wNP4c
	 nQ63MjA+oWZdBuawy4R4W6ESzCiHOE1+9KSaWCPkQb/StVEufLQQ4bfJwSotZESpH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjLNnZk+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9838D606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9838D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjLNnZk+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso331882f8f.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 12:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278762; x=1797883562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
        b=QjLNnZk+QT57GVQPSwzDfX9pGSvGerb/AjHPNN2okA2cfW1svBhJ2LXiSe61SyL3VQ
         JNMNULjIFqM6l6hToVty5viGzNrxJaABU4QcWGx8ganUz8hrUHuTaum1D4AnfNEHd95A
         CShrdfkWjtgArw+MeIsKPDi8X31tnhE2v8HuQ7iOTLT+MJHm53sxN0FcFe8b7rKiI7Wx
         vkyb2d55KmeDMNXjpIw/cN7caYUK/VMYrReM01eB/FhOMCRrcqPDjU7DKgwX09LC2u2A
         BeTnv3nV3cqhPvM9lv3/LKdBmKKidt8JVbxhqANTbKXm0pa+jK/w9LA11rhhdKqQB8Ap
         kmNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278762; x=1797883562;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
        b=l+XBv2fJN/FeC/ooxYIy2VPA2Lsk9kKDlFS5isRnNl0QxJlY6N/1coMs3TDWZdPacg
         QBI5MAJ34FWET96r3d4myN4rxjgwS2JIM2uSR9D2t5hQvg3OhzaL1+/TrZzTY60T2/wt
         qJYr1YvIx9aDzVFUrRWA2jLSJdFIZ96oMne27YMleriBza68WYINxZNvDWv3FSHZekkJ
         7xJlDtF48y1NLAVznO+NF7ZjuAZGuhNfHzeulCN4giJvdPChNQYVpL4+Fq8s87Ldr0zj
         Y/ZxHcJMIG+ey/NDOeXbj7ePzf5/y04Vqd51Hxzn5dPcmEeAvNqJEQQWJCjPcM73g0tL
         hOqw==
X-Forwarded-Encrypted: i=1; AL+hErHJNA8ubCOxknyFCX164au/9VujfSVtR2UrmpXRTLMruKerIseCNHyLFIAKAzrvO85ptV+H1TVWCJzIvqI1mRrw@vger.kernel.org
X-Gm-Message-State: AB4q+uFCxbvJ9AG4JrkgLSaCO2XSChfRyoznBFLw03kKLb2ZTI7jLOCe
	mRoC9n/Nhm+cWo5iL91E6zJ4B3HFBscPNT44KneSISc1n1MBxjnLWiuW
X-Gm-Gg: AZFdTZfcDMfjTsiU1IHp5uq3tmfeCxWrAstKrPyvO17cSo1QGRaEOJ9WHjMoClRqc0f
	2rEzlRromcpXYETV/0wbIP8t4dgQTqGd3RSypdg1k7g2Rwjh6manAFs8W0PBilc4mBIPPgVUNKB
	izYaPyaMjB1WEyFHcbAXwEjbTqvcAprbpNhysj606MqmH17q3uuYRxbQexA522k0nd6j6CBcffY
	jvfCDUAgFuR7pZkSyvpqDQHuuObJYXwB7znq9LuVdMh3REDPiwL2Urnygdl1AUJ8U2UePU5u2r9
	zIGxPbA2B+6vBwqnywCsPb/eTmnAJ+eRZmjHi5RVePPMO8UdJKoLmolqUR4cD0KqYk252ZTasY1
	ODf2xjG8/7v3azq+ezAxps/EuM6L7TxAV42RXSdd1D8VCxgSsvE+osPO97ltPs+2IXGkE9zhKKT
	5wX3ODWLzDoscQec1OPZuyxRgRs/WjYmlA4eCxG3nAgOGt36KxOOSkojROABIuAAvMk/p2MssIj
	wv2GhQVWfkg5MkTLMnte+8LJmkFKOOQuNUPOqJYVTbUUu8HzIhCfKmtUEcr8TLc9Kz1kgwBeAjp
	u3w/80gp8tSpBLudfM6JUj+3pgg=
X-Received: by 2002:a05:6000:220b:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e905ca95f8mr93556f8f.25.1797278761527;
        Mon, 14 Dec 2026 12:06:01 -0800 (PST)
Received: from localhost ([5.83.201.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043acf52sm99554f8f.41.2026.12.14.12.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:06:01 -0800 (PST)
From: Colin Ian King <colin.i.king@gmail.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Cc: kernel-janitors@vger.kernel.org
Subject: [PATCH][next] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
Date: Mon, 14 Dec 2026 20:06:00 +0000
Message-ID: <20261214200600.404230-1-colin.i.king@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

There is s spelling mistake in a dev_dbg message. Fix it.

Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
---
 drivers/perf/arm_cspmu/arm-bmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/arm_cspmu/arm-bmu.c b/drivers/perf/arm_cspmu/arm-bmu.c
index aa4ccbdae7a2..aa7d1fc383de 100644
--- a/drivers/perf/arm_cspmu/arm-bmu.c
+++ b/drivers/perf/arm_cspmu/arm-bmu.c
@@ -284,7 +284,7 @@ static void arm_bmu_pmu_irq(struct arm_bmu *bmu, int imu)
 		if (!(reg & (1U << i)))
 			continue;
 		if (!pmu->evcnt[i]) {
-			dev_dbg(bmu->dev, "Spurious oveflow on IMU %d counter %d?\n", imu, i);
+			dev_dbg(bmu->dev, "Spurious overflow on IMU %d counter %d?\n", imu, i);
 			continue;
 		}
 		arm_bmu_event_read(pmu->evcnt[i]);
-- 
2.55.0

