Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345974;
	b=NhiCLAa2AJ8vYbK9dd7iMHED/lWvS8NCAH8EHmf3nDJO7eFBNAPtQv/fzQYFmq1Gr4yf
	 N1lTc4CyuM2Ydqa8qpa/mgtNiEcDkPXQ2Cd5ZZaAKn9NNe0oWW91HSQQBi9jHtNCNM3gC
	 swNMGlyn10dlJDS+F8PbFdUWX6O8h3IJ4+NVzDvpdfxveRpuFD7a2WM5ryEu2g+exGwXJ
	 Z5qbyCuaCXmVAz6nKnwbPzDYQ1oZEQuLIojwAFmzTO4Inlkp31miI6MlqylLQke1KHaoE
	 xDXuRwDSFSosw1oV2qauQ2B0Y+DNNgJ9rNWoqtQ6f7aSuwBSji1zIXBmu4KbK15npPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
	b=SM1UemCA+DDjsun/Q7fwwSeg8IuzAhR+/81y38H8f1wBdlP5b946KSfKIa3Zbx+x9yBh
	 2gXG10uPsBpT4fc0xrn15Uw1mH4BxOmynTgi0c6+5duKGg6WZrlwYF0NuaCGCVQdhTcMh
	 bC5gUeXWVS0gOkmCsLoekty3EuR4EkCJt8g2blTbSjWcHCn9J/Tk71VxA7YKGMnzwkQrj
	 urx4lQ+/4gyluDctLZsVGA5wyPwqQfNyxfb26Re63Bs6y0eaVeE8ibBg12RxYccofnu2T
	 tre+AB/6pH46bb9CjXpQAYdkstMLF4QCFzNjmfcnXdXjYtjx8rXhDuHtHjC1NBAPqog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCli3Fo6;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C5B606A33D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 00:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C5B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCli3Fo6
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so304741a91.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 16:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345974; x=1796950774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=iCli3Fo6J7RQnRYFDzo0mI4z8LsUKA7ooVrVMMKld+z6mBgvsEfKm3IKtt+glNj9dt
         6hL3+ldiK2sWHQkNdFPsRMAa245XBh6JIJL1lUHUYhlZKFAEqw1GmDsPFIqLkgEdvv70
         0QBkrZOT/r3B1k97jtqE4HjXVLljtI4yJbsRWAnM+hlcoOD6OiG87aZkm2HKVP25v2M5
         wzzAxUkMXIC+o9NAX32hz6Ucd0JdNiU5VjLUsL4iatCOS6X1RzhcpPPVngxbIon++pbL
         kCEbAmBeeh5BdalJ5imVDnsjjeAvoghdqwBYQ9WhCbpaIW82cTjrcKCRmf8PxZaG9GFi
         k//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345974; x=1796950774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=Xem9dzoMgvXSQz0xq6auvgnVnjJjjf5SloRED1tMi8Js2vCDleUUgU8vtyoKn2Y8v9
         2oMe5KaEHnD6r9ePTR7vjlq6szovQ/Ac/yWHyMHSLdqCgaUYe3QdSdUkQ7G83aQCkRsO
         C7umd2VJOHDdArPjwZ9wBbUCYrgUjqKzQDNAYT3Tp+x0n0BJwxcSM5kVPV95XDvFYAuM
         KQ/6txADxXydx4lvBfkOGnRhiWzDNyl+2YzSLQ/iFMsCCTfdZJXApZqQI55CRqqG8iVt
         QiP/rrw3XfyXr66+Rp8XeYY0zbOEFh+yeNKNGL+/sK/UuVN3wNpWkzf5EwVwlRiUVfWC
         5HOg==
X-Forwarded-Encrypted: i=1; AL+hErFZ4DrWEl0XclzEz0hl04yA/QYy8IVa7cRvKHV4OEMkmdrXaVO1+YIYHlK22XSXU/22rbSNVqfd5W16OqLPgzzl@vger.kernel.org
X-Gm-Message-State: APuU4Z9+73CBOLgKH+hu8dkCkqMGdEXZUb7PeA6tfZuLE5f1Iz5dgw3K
	6XnrfBArqYkYN4ZZfclYS3YJQXCu/SLsAQQN7hdX07az9tzXmTud48xN
X-Gm-Gg: AZFdTZfzaxCQIre8h5lbdXtbiEUyFG9aSyUenhwlfPJ3fS1nUdZinpdMsN255F/j/iW
	HKzt5C11jn7WF1TpDaoQLMyp8MCsDvxQfMQ8cbhsxnMlHn1IhZov9itG3v8NIc2R86NGM/MN+/q
	WJGtVLhEqDYFFK6b0a7HAAz6JOJZ3hslGd4C9e8wpaU4zyYcG9QT5RUIFadLE5jy5qmLebUazLI
	S0Na+2rlfpjaTbxZQ049CZ1zfSmmPV+9gvv/fDcbqFHY8Qva1eORHBAyJYGh//Q6UwQxJz1Wxpi
	1R5NLFvZa3xTIOTPkJY11Qoq9BZ5JGH2sX75jK+cnSCaal09hcAUZBP8cTWS1sbls5yZnDcwkq7
	Dg3gJI9gfYulf1TZPfaYrTWAEstRwzN31MHYQX7MWbhINbre5+uRWDPtX2HifFVzJNovUzLvJ+V
	dDAg7R2xLufywlg8t7eg6gtny3AAA6KoePAw92k5BQJMsxzEHQ427Nl2OdBdCC4tb5LjLKQHl2O
	xDNcFLIZnEdOaH3Fx3T4T2H9QV0D7HzvOdOowAVNohuD/7PAhghfE1cSghC0uktBzqXfh86kCxR
	h+LQPvZ3FooRvaGXc9W/TEsjjjC1AwUXIgA/ZQ==
X-Received: by 2002:a17:90b:4cd2:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b5e0619676mr162376a91.11.1796345973728;
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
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
Subject: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:59 +0800
Message-ID: <20261204005905.29740-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3

