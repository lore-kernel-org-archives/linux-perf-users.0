Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345969;
	b=atzcW3Hs6+wwrutibtUV/kJtPztiq9DTjGxzJiPqqe8CqTgXIDC+ysVSnMJ1yoQ1RSC/
	 DoBlFgaaVp+35zzylg0d5DBYrKcDKTyyQWoQrnEMA6SXIwvuVV4WJBLhS6HCVTY68lxub
	 mnIuZWbHMQYRATSi1t7Mj2g8itbIysJOhGXR63QhiqDnSALcbmbeKRaOgwbbV5CTXd/2Z
	 2/fxGouP48WytJHUpagd6YDM6sz26ZijCKdTZutZd8Er//NtjP0ocb2fWOdpub97K8uXV
	 HVuPE0219sXogTTpdO6TURWyffjKeCdzt23xDTnWNNBXmPxLj7AOyE/AbmNXvAGT26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
	b=zpz8kT91vgZPNBPqjwkA4SUMdB0dAAtmo3PT9aCaB1COjjtxisSIaWpSN3aCkXKkKX2j
	 BbHzqzSj0Mv6+nJdPRGqUrJRolw37W3FS10MwvUMGY1y49EHN428SnP86MMJcpZjAG6xn
	 JiFnVMZpvIMntkuK5aaXj6+if9Mp6iYhlpFAvYWlm8lDpLEhok3SGbf8NW9iGIduWw+36
	 zJ9Sw+Vyd4o3CoRFi7CIkWRQXCZNTqnRX4zY1eA4HNKd59fFVdEjl+98s5bP+fV7kFjKW
	 Ab1E/undQXe/5jWe0f+RVlxwIwTP531a4bkm8ujzOvi0ruTVNqAmKVMp1Jd0OTvJY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aurYJr5d;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED84606A32F
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 00:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED84606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aurYJr5d
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02ee04378so4502995ad.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 16:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345968; x=1796950768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=aurYJr5d2rj71qF+O/dRvvHWT0C+KeCBVaSnZ2Ta0OO8a9buYwQFBsrtitviauqjiF
         2gfy5wJb38qpabQi4vegYg1fBsg+PytUUhrg2qq9p17P9d+XfLrynXMFzR+fdgf6NYW2
         42HQblZJdqUtC+J9kn6qgR1k+VwHV/hC0W/DTp0bA9saU5a7kaGaYjnBSOCubRq0hSCI
         G/ok8OCOT1W0CTRd74QPXC1mjFYxFUYmWFkpdBgf4UZ5IMi626H2KqZdFT8lpNXfkED8
         eg4Xg+FOKKo3UsLejwgPoIlkGKfNmJinDhlEHWn6gNW2c+lOCBfSAjEmy4hU41W9CGHu
         s6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345968; x=1796950768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=pLbuE1mzfX0C/R31KGM/FpkpgLq3NZHf8UkuK+9UK/02FrFaiFLfsD4kEVAzyIjV0T
         ZEa1mQK/nTVAsIEelGTzmItLNI7oe0+oGeu4gcsUZxeSBqP2mqj3LVjuFndj1PdOjzGL
         oRkjh7Q09YLaN3MeWu/GzZxoVD2GdBanogK+WUQe7O46746uU9U2yBJiTvz9iQsU7NvB
         ceM48HR+msqU5WcmkTXg07a1UQmNxx5lDd75Hp+31yFPuv6Jil6e6Q+OgeR318JaesMf
         xMd/AiKa9aW9Bk5fMmBPenkzUA2Os6m5c2RHEY0a8M2iTWBDpojvfCfcyM1PE3ivAjaZ
         Grxg==
X-Forwarded-Encrypted: i=1; AL+hErG6CjoaolCqP1Azf5kH5/7RuOHCtTfBx5x5IKxWoQG5sF6UuVFYwnCS3BUH4rO8FHWgUwnlQKZEiB4EGs58M1kv@vger.kernel.org
X-Gm-Message-State: APuU4Z+szfnfALWdbfaRESBdrDOipAzAPt0d+hhEPJ0Nzq7LFp566nvK
	VcJmAoKsKV73s1Uue6XAoTxUTg8TA2xfD0pAmRrfHnOVqaBCZrG9WwS+
X-Gm-Gg: AZFdTZcjnh2eWIs0/SkBo2t/CuAaTUdeHCIjU0dTCIEkKkGgL/KV3xEoE0aCRnj9qHs
	3EoIySYrj+N3MIHJbZ5hhdKolzHiFYa4oCdxp3Rbxg14z5eU5CYCye/7cDKDp7AL5th4WoCWz/+
	OFTaMCFoAydXryyjqgMjLT+ccFPHU8QOs3Yrxl5vZ6LivvTAX4AzdUEl5l2vdZOiCUGQEejszBY
	AJNOtzYgN6GB0r/Pvl1jpfJDznDQ1Ju9QmpHGaSMlnu+FxV49ap0uRxnQq77plsT+K15cgyZjf+
	hqi5e/u7RibgDTX7OA98L4CXem4Zv82+uI/OlocciCcYL5ZSXx3cgfT/Udxlx+yeGQ8IJ8Owbzu
	FY2Q0Yy3x6tJAZ7GvfKMsaby2I9wex0HAS4l49haN7SOmSzu3HMT1DfWRcdS7gxwCfr1EjEqwIh
	TBgtAgZI9KxcJSQpQmezhGXzbmXladqDFAt5DV0I9Rkyyyf7XXSOlQmhdyglnjv5PxtMXUGTybe
	TmKVpvX5Vo+P8oii5Evfyomd4N52TwzJsT7lFnvQOEhmIbejP9wfTM2ZoPB6sYsOHnBVTMObO0a
	88GuOSMY/uRGffL1UhnijuEBWYo0lM/lWnWVaw==
X-Received: by 2002:a17:903:2ec8:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f1ba23c31amr2760695ad.57.1796345968356;
        Thu, 03 Dec 2026 16:59:28 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:27 -0800 (PST)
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
Subject: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:58 +0800
Message-ID: <20261204005905.29740-3-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3

