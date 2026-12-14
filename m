Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274883;
	b=Nq+xQItGdJbfgzTrUXlI62MBuQvc2W4J9GaEFT6yauUt7n5yEXJNL/zVCOXp7uEKSKFi
	 PfROeZWGo4whuAiEiue5mMEuMaGupsJSkkvfX51/c7gBphG/vZliXz23xJsdpIjO5C67g
	 tJr8BCtKwcjG/sb7G7oXm0Rszu/KkjdzjjEwEW5W/oE7I5s0UA0HWiIXfwj5hChylBqY3
	 4ipjzKeoZzMGTUORq6F18ZM1+yBfY+OUllKnsOHalgQVh3NOlcG9eXg17fCTawvNJSamR
	 1o/K4NpcqhfzX0pBzrFF7jD6kNBsCWdfR7lvJXOBb83WHgsiv12mOWbpsPJtTAC3OzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
	b=h2D+DyhJVMqieid04QTu2INGEXEUgQEeXw8aBYCkuiXsOoUZsRTTg0Q2W2C6CcKhsj54
	 qYOQtyR2bZy1uymzb9k+uW9cDqYlC/FmYU6LXqSEm+Uaf8grCN//udSrMNFrXPMsG4GZV
	 dph1XOxBwNWqbSPXbba1nF0q5ZJpn/EVwWRfyZfMYJjKxEsuQ5+CJZrIfWDLpAr0nyIKB
	 4Y0ftIt7VXyEqpk6wGRfhSO3vqQz4Bsp8n91H0mVNqIV/v3ZvbcGPdUYoXqT2ozu1dRyl
	 tU0pEgpJK9rn7JqFsbzvVQ/N4lqilb93m1RrioXieYDf4ofNw2T+o+wLSww2PkNxXdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgNUoEws;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEF8606A336
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEF8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgNUoEws
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3be03de8so409202eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274882; x=1797879682; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=LgNUoEwspp2+sCZlZo2K68GrnIBtpxYmG1KOOEuhmLxX2zYmpTar+dGLOgQuV2Ccd7
         x0hHmTUkJfutqzKRO4YXRH4P7GADwBIpH1XnhHkQXRSYDn74p2cUkySNqFlW108uUywR
         JwJrFSkIMkWv/PCnYaunAAYtUvohpRYdzRwZuQsgYoouVQi8B+FUkeRd8VaUiJP37YhJ
         zz0rZaox7ook8IHC60DSmQPjOrqRJMyyawVs57sywHyTWHzXrO7CLIPxihyMhCCf0clM
         +XCgYcam/v2qaGf0BaqBaVhQ+ctBRrRpWksJzUqut6Yx+9kX49GkBKh8RJd2yRWCtN9g
         7teA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274882; x=1797879682;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=ZZAYFKnT923itmEITZ9UE7PbJvqfXJmHa71yCYVSyL1cEFg/go4we926NnqgCPEmjs
         d9Ga+NAQf7shZVqoC/M+GHcFsu7DI/c1uBmCz/IUCe22/J6jg+LZvG9eilBthBvPgDm8
         OoX0uSv/luh2Gl17+Nqh28NhHO1sXfJ0fQYmIMDXvQ2wHSAAbcAhT1S91CgFPqEEykTH
         kmDud3qPd30DMbMk4CPIvvcJwwhS5zSGJw7uscNuCYz2N3YR/fnPV6HDELQr4NYweSAa
         iRneEEezEPgWDII7VrC9BhqGNiCBSYc1YOTmrTmC5rKC+NT/y6A5tcTCV633XSgbLhKw
         dqXA==
X-Forwarded-Encrypted: i=1; AL+hErEBG63F0ugLjXieUtHhEsVJsicnmwQSfAAIw0iNeYkRSuTo7YW4J0YG2wAcbCTvSy6RSH74EgNlF/1pW5TQyWcz@vger.kernel.org
X-Gm-Message-State: AB4q+uEFc0H9Z5DaQze8xt/wk60XyQ1Zgs+Eey36kW56mNVLo7j+M9gO
	kwwAkoOzfyxdnuKGtt0KTNla1syfVQTmkzkXSGp6inHsU9HpSx/1c+NJ3jRnYQi6+s2XkwGhWg2
	PtAZVPc/bZA==
X-Received: from dyw27.prod.google.com ([2002:a05:7300:881b:b0:389:e839:7f8b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b07:b0:386:bb1a:bd09
 with SMTP id 5a478bee46e88-389fc909177mr9245662eec.12.1797274882048; Mon, 14
 Dec 2026 11:01:22 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:12 -0800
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
Message-ID: <20261214190113.793840-3-irogers@google.com>
Subject: [PATCH 2/3] ARM: dts: broadcom: bcm2711: Add AXI PMU node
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

Add the Broadcom AXI bus performance monitor node for BCM2711 SoCs
(Raspberry Pi 4 / CM4 / Pi 400). The two register ranges describe the
System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2711.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
index 5e3b4bb39396..f3111e562fa6 100644
--- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
@@ -106,6 +106,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x07f5>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2711-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		pm: watchdog@7e100000 {
 			compatible = "brcm,bcm2711-pm", "brcm,bcm2835-pm-wdt";
 			#power-domain-cells = <1>;
-- 
2.56.1.987.g2ec0ab4260-goog
