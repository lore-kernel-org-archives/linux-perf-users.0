Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274886;
	b=S/4dd4zBWCkOuZ31S/6+1/9L5ep4DjTuyik4+FS95W1NNVcqJSXWwjrEzDck/vE4aDtF
	 8mvBl5ijAh/YdRLt1WU0SonLAX5fjY0f7vNkGWEF1KGh4OWXfaZZ/Jq21j7igKfyGMke7
	 4ubx1JddK/e0NQQSW83f6OF4KYnmAl6Q/P2Ua1oYctrHvXhLCKlF7CeoMecf4WGpLdEJL
	 MytkLgWhsmXACxmdLOULHO/guuR39cctb3D8ONLDZTw2Oa8wrxFV7aC17ejEGHzBmss9R
	 j2B2X1KkXI5B0hwfnq6jvCj539OpvJzKyE+fwrxb5O+iQAmpHE894wQl/0pOwF1KBTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
	b=AZvTT/5RDZQUu20NwXw5f5kGgUaiemgDgtGDT3cTKmkK33k2wjRwMYUQWiCZOo8DKind
	 I+AhgmPwGDGpGeg2WxYtQU8L5wNNJBdc/VfwMkGTR2zGZ4yfI2WlxCndQ30VgBYSWfDZc
	 mUNAQdY7H4Gn51yk8PeAt0crFtswTzYReywxZBPn+Z5DX22E1iY6NvCAh/uMxew5tkUkw
	 oV0KzqaBTB3qSoMScBeM8Pew6oTMfI7z6KS4iQKX624dHYsbQHSyTp0aSVmggD9A1omVT
	 MJVVq9gGMuD2n56/x6Rzkg00SV1s4h4BolxgJI5y7n1gclwNX6Xr+fz6/H0YJM6auvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="G/71T1/R";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA215606A6AA
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA215606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G/71T1/R
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so7015012eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274885; x=1797879685; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
        b=G/71T1/RGs2h43lFnnNxQLtTOsDS7J2kkoAzAD07+NnHibPg/NU5VCDTLkNQZUJqtx
         3iOBAcd+zYInMmcEsssHv6F2CTPofHcgIVauuXBiiMMHmjtQpLOhNNCHsO7pBqLuI50P
         nsVPxmrpNYvsbdjZvlUJAobz0YAxEe0rj5oes2sIaLPZSUhsoEXxhRY0jOmkl0lX76Hv
         8i/qNiLsZAKmZQ7ai0PmX9echrYdQrzBw0wPATMzzxv+2VwB7+npurV1YrtpykEnJoG2
         Rb2NEEXXLjHkYtq/ORLdHgIrvNZsFmXoyUtE+w1Y6VxY0PMfWTYDKdagLU1q41wCRkwr
         P4bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274885; x=1797879685;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
        b=kxgn/SnoehNOFnnEvU41VEEVVFPM2WicrWGbnW6nAh9jaDo7Hs2U6Uco/3ia2RuV/3
         Nzijj3B2P0ZzlEd4Z/zoq4dwqfezzNnmf2OOVffYwr2DarDk6/La7u5Y9JNv4O0GAjr7
         xfXyZKORTKXfS06V/7Hd7xXqqqv3B0iPyYRKJuomMh/yncBzDKk+N0etogqw9rvhVoS5
         c3W8b6Z3BgygGLtOi24V/H7TKTVIqrGnLQmTOREhfEHh5T/eFpfJlF0+6mWTdYsYPSwG
         UsVKC8vpzV179r6ailoql4DDW/LOdqUKVn2bKtb4awSZYxEhQwTtrCSqj+nEnZ9vFhmj
         BQ2g==
X-Forwarded-Encrypted: i=1; AL+hErHYw0w98dn71eQ5oktDyDEoBe56XRM1PsnS4pHb1iz83yZ8GYVTtyGFb+dolsn5DX7dJTbBPkg2kdwXvSi/aZyt@vger.kernel.org
X-Gm-Message-State: AB4q+uH7K+MwFzgHWMyEr9JBjz+7wtOuS5ukxU1U1V6AM/TL+dGC9w07
	msYbNqFykBRn7ebvtb+T37TvVPMGc6V8fp1Uc9hLU1yTYwGI2HXgoPRNY2I5w5kVxLi+6CjZLxj
	+JgUm3c5IWQ==
X-Received: from dyvp21.prod.google.com ([2002:a05:693c:8855:b0:387:484b:dc7d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:818c:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-389f63a851dmr9155962eec.26.1797274884446; Mon, 14
 Dec 2026 11:01:24 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:13 -0800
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
Message-ID: <20261214190113.793840-4-irogers@google.com>
Subject: [PATCH 3/3] arm64: dts: broadcom: bcm2712: Add AXI PMU node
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

Add the Broadcom AXI bus performance monitor node for BCM2712 SoCs
(Raspberry Pi 5 / CM5 / Pi 500, both C0 and D0 steppings). The two
register ranges describe the System AXI monitor (0x7c012800) and the
VideoCore VPU AXI monitor (0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8..5d3d951aefc0 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -250,6 +250,12 @@ system_timer: timer@7c003000 {
 			clock-frequency = <1000000>;
 		};
 
+		axiperf: pmu@7c012800 {
+			compatible = "brcm,bcm2712-axiperf";
+			reg = <0x7c012800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		mailbox: mailbox@7c013880 {
 			compatible = "brcm,bcm2835-mbox";
 			reg = <0x7c013880 0x40>;
-- 
2.56.1.987.g2ec0ab4260-goog
