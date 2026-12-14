Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274882;
	b=p1fIcxlG3vmqCGZkSTuqVI9vTxrx3kfqLjfA3iSbevBLuF/LCfHb4cc6KCugRQYQP51/
	 a/ziMd4eTb3ineNZuz4YjJwi2ypuNB5wIM+mgYjpi6tvoW1OhxA5H4CEtAJsSXqE4945c
	 ELvpeGE7EOJVyTfIa1kQIgbcaWy3V0wYqvxeS3CcFSV2o7DuNqrPQQOcERnlDx4TPRIPK
	 qMZBmFFva1r9YJWsNG5CLqI2H9PIsDWBc0WWs82JE395AARgq6c4aR6zCfGinEsmzMXIx
	 w+swoFtfosWlz8ehKlG+yqk5na7pZkYHRg/zQysOlOn0KxmRq3mEYb027NKDmQem5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
	b=FRp5KkGVv5VKgNf9bnNkTKjc1QInMAqW+hy+64EyhrVrtngU1BesH4L1J3mKdAXlhRvQ
	 gpqh0VGWmdKY1ZvvV/yad/VffKPcqGSE1mG/eC3e90UirTwvNAiCdhX1t4Q31RpUUDdhK
	 51wYJqLmLvLFKGx/aOfYKxz15RY5+MVpAANe7ymfYhN34QwiHRO78No0OrsxWMaqTT1yW
	 SM/PlE9Aa+z9bFl+rTnb7wbJuC9JVi0AJyz6wPuG+6dBbhZEp0pIrn6DvvJWwKAJfXX3M
	 U3scks89CwwPXerNo3U7WBqIiz+g5bDS5vrAqKzCaS49E3K5AfIVVLHLVewLsqBF1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOIsBxzf;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3226606A691
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3226606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOIsBxzf
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fbeb95fe9so4527796b6e.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274880; x=1797879680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=BOIsBxzfro+Ml94VimnxIquLlCiKhe5WtkfH6zTojSt68mBxHrkJbc1RQGe1qJWcLV
         AGYy3SsnQMXfTKDAoySRnKrbQfbS5ZJ1g/WZO1uChkOl+NMfV2Zr9eSdHHV9tBpyZMMk
         +dlqVaWFEP37mmTKdNST/ik4TSdHVICsoXOwObnk5JbChjQ+53NMm8ZEtIWrtWZ1Ujj9
         4XRiFS0bLWsFUKh+tTFpw1s4mAG/EllMtuy+PVQnG7ziOv75vLOGqFUZoBiGSkI+nsaG
         Uo9/R7pfRYlSCEq319712znI47Z2ApCRPeoVarvME5rU6Xfji2HcBPDAbjBvP1JBGEgz
         wYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274880; x=1797879680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=iv5xjeNUk6h2+0cMWvI5NV7MOCAaOtnWb3mLUr9euw3u5EGaPWIPstPjJHFwpbQ4OC
         QEkLtG0gFE6S7Hi+4K3XvdKn8pUNfye+d3zm+1krlfgY19v61ok47uHAC0+r+PivVxg4
         EjspTp64ewCghvijjWRYzmNJ3lcL4Y2h6D34f73JADE5cL27AJ9yn78/XqsEUx9k+Pu3
         LPW45dxLVhURn5sHE99HeMBV3kvFzT4fFOngkpfNMbHO9t0eEUoec7Ro1mPHviDdOG0N
         uYbsUMM/YkentkLsKX9eQLf71e8kUe/Zt13TFwy4BPZG3h4lQd9l5DvVYSNK1pRzqrcD
         1x1w==
X-Forwarded-Encrypted: i=1; AL+hErHPKEt3B1FqMdM1pWI1xKPBzi8HoKo6whi8xsH0LGm5OMiDim2XBxK2lv2AC3ZWDWYm4adytLLp+mWH5qDMxhUM@vger.kernel.org
X-Gm-Message-State: APuU4Z93N9cjWBi6DVUEIp0BSV4qTw1lWSVsgNBoGgcnwV7D22LKx70A
	Av6eQILg8c5/8L2qzWVmtwF1XIgcBNVarOf/nghhBOKM1J0Qb6fjVETC8QUklnTVrCOm8lo+gc9
	CfXlj9Xjcqg==
X-Received: from oijd7.prod.google.com ([2002:a05:6808:5c7:b0:580:1469:65da])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5193:b0:56a:dc07:f216
 with SMTP id 5614622812f47-57fed857a3fmr7945361b6e.5.1797274880346; Mon, 14
 Dec 2026 11:01:20 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:11 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-2-irogers@google.com>
Subject: [PATCH 1/3] ARM: dts: broadcom: bcm2835: Add AXI PMU node
From: Ian Rogers <irogers@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stefan Wahren <wahrenst@gmx.net>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add the Broadcom AXI bus performance monitor node for BCM2835, BCM2836,
and BCM2837 SoCs in bcm2835-common.dtsi. The two register ranges describe
the System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee08000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
index 39eea8ce1058..9976d57dfd81 100644
--- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
@@ -49,6 +49,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x7f35>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2835-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee08000 0x100>;
+		};
+
 		intc: interrupt-controller@7e00b200 {
 			compatible = "brcm,bcm2835-armctrl-ic";
 			reg = <0x7e00b200 0x200>;
-- 
2.56.1.987.g2ec0ab4260-goog
