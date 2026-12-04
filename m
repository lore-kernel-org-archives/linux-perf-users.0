Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345987;
	b=L7IofFcxxNWCDtU9Bqa8rHWRNQ5QXpxnu3/b2zTWwqY84ZUGEL/HiG1VJ+9LGLyarhZX
	 ev+qyJT6+uLdE5lh5qlWPsVjN2Rv30ru3BM6CXFdhr9VeWZWIWMGGBcOY6V3F9s10wpTZ
	 WBBp2Yd+O5vJhbcwFKzvWiGC17bPenFGaL1b4UObStvVVf/ZrnuSih1wtaGMIV2TApacz
	 ESnA5NHP+fiY+bzewueU4+ENui30ZMgKj6MnMly7hbieN4GXPAB1bd4CxThDDnG4D/Hyo
	 Wgbnp5iSfYhVKphHXpA44Fz2XQoRa2tYMh5H2fxPGpkw5Mak6DSXReuUdw1bg/345+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
	b=b4cTKkVFaYIf1kuIQM7Fh4Z9RVFE+3FjnwERsHUFSCnwO+mrQTvrewdYKnL3Oy6fSXT8
	 zbg8ztaa5LzkTJBK/bNWfr3veJ9/6rSvqYoeJDKyZmqxdHd6volHtgWQFX/5cUU+NeaZT
	 0MnCwXt9EjYly89rM2fgQTMc/KuMfERz6Rbk2CojF2oufLPl4XFztwzFgLAA5S/+t4PZp
	 /XK0xjrN6bqRECQRUp7BZP3dA8AzAfDUQE0DZo7KhTdyHfR6sCByGH5oE0W30ytQS9tlb
	 aEpbtooCRS6xkyLqe4ofJ69YoxlaGFWwEukWIdMCWPHzHgDikCPQZswUFucmju7TT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPp0Qk8S;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CE2606A33B
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 00:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CE2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPp0Qk8S
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so210918a12.2
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 16:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345985; x=1796950785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=iPp0Qk8SjqU56dsUZEqX4OZVyOoY2rbXb7pzAEbyjwwEKf1pm6h1JrI6LL4P2Xf2OK
         229VnNH0EHXKeM0bH6MpAcR0pKe7/64HDKe6TKe9bkJaRCoAcTHSC0hGhZ+gGpek1bV7
         96dGpHj+yLmgyHGpUOoF3iAjkaM0B6m47tJE+kk3N8qCBk0JqKnySFTthEO309JjY6Ek
         jSdA2iMZfosJ51uZY6N6BBSmEz5Sw+il9xIomHsyw77ErhNv5v8wLNdhT1UaAj6ZkOaM
         AG9wLh7upLoszfkSIiRAZFDNyOQCpNM2YpJ+2KtVs8luD79NN6t/Dbj00nmCana5O3wm
         iMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345985; x=1796950785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=QeWrycAzP2Nv39vwN3FvbX/pwTWLrR9yhC5cSxVieobfqwcrDO5hM0wfv9+RsJ6E8A
         DJDaE6BBVCP0dZ2cWJVlVpcc/qDpZ3RYorV2YbJ+VSx0WbEwFjeh/Px4BOH7fKjS/8/x
         9yM2x37VKQ4njxWoTQBaWYGFugDQqCVp6zSqlMLnQpk8QQ8DojFOnYiiWYC8w8aF/cIl
         OqOtqjh/4WOkP5VhYMSUa6hCZZHl4NN1ckSZ4xDCnA4LhhkIK2NbxlAY6LvEEv9ESoP0
         isEBTQuSeCclV5fxaK2YyyYBqSaq34uqMMqj/aF4rr+bItBbkKIlgSSYDpW5zYDbzyoO
         Xqiw==
X-Forwarded-Encrypted: i=1; AL+hErEz1vPKRhmeROaBIB8fSI65cQ5cVcrY1i2RPiJ7QeZVewqFmWsJBw1/kDO/ApsfIqleUqZPoXaQEI/tmDrAMjiY@vger.kernel.org
X-Gm-Message-State: APuU4Z+O9QLIgbZRVohZgM8m2A7YYZ1jMaPuXILsD4zZ+Ul33HLZ2Gmx
	Cdhu3CNVb9nWB6hkbPy9Hn5DF04R/5Xv+LXPnyTscQ6ITohxPCVn5pTg
X-Gm-Gg: AZFdTZesygHnDdIZzvmTjCi6hI/kiC2sDkExlW6zc87CorIbqsXD6w2SkGVjE/BxDrt
	u+OaQC1LvY6ufwRnx4QhzaPv3jpZxZk6/IsGTT4OwW6yqgawiEhdin5tGt8P4svANtm4Vm/IALs
	szPpXk/Kd7x4ZSumDVMNN07WGehI5/z9XaA2tBDrPtWnirXNvbvrUb9I6k131Yqw5vMeIJuG/8n
	g/9v9HnKJIpRiMlxH95lF+RsiLKznq9e0nIV9BSG5Y/tz0Fnc3e6ci8xOmYDKpV2SW2kPNoOHfc
	pCPlATCMHn5K3KThNt/PJxFJstHuK/J3CeGJqCam1hjzF4rHGW60jPbaDYwz3KpVDytKrx75Ct6
	GzGvdJw6zwA+HDbpW6frG3OJS04AlEVwyB0m7rTfwpwdiLhmDNh507hef4rb49c+R5pnJaYjoBA
	7rS130598eMpwsXow06XS+3DuiillgN77fH41broBpl7zlWYQ3Oawo4mOtnoJiXhl5iIvpf2Aiv
	+O2jBaGu4eocQzXqZYar6tV5pdeF0a9zbuqJtZChah9zkvAyPKY5IqoX5FRtR1IZUA7+ZWu80ML
	f3T7DZbDrfiqldU3AsOzzTWUhEJLn0kubffAmA==
X-Received: by 2002:a17:903:2a8b:b0:2f1:9d4e:15ec with SMTP id d9443c01a7336-2f1ba139cddmr2751035ad.41.1796345985381;
        Thu, 03 Dec 2026 16:59:45 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:44 -0800 (PST)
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
Subject: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Fri,  4 Dec 2026 08:59:00 +0800
Message-ID: <20261204005905.29740-5-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000..a66b9b52c5
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3

