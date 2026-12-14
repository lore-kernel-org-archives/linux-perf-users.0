Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274880;
	b=uJyTgfBj/kWKxq/HXb3ylslxKfePQQLEYCN74PiwslxU9ImAnd2KXJCWj2qjwd70whbm
	 BQuuKFEjyn3QoJU6Ut5pNaIipOEAwIN35WI/JjBZG2IrzuwEt3NyzrTKWQWJRQbL28Sij
	 kmUieDXbJr8Qp0SZVj3U2RlObRPmf3nLM/ziF10sTlrdG8vIZs/3uPNl+etPEkqeWTbT2
	 rFxfsDKUSzmjuruDL8VEPoA2SyS+c6ScgUJjFudMP46K2AKRctFlWNdGhmxWxrLOZn/N3
	 OjC5T3piVEsLtPjOa/MTLj4qDAkHvFtARQ6ZgK3YC+BhPjDl+oCjiVX4vEzQ8fkvWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
	b=fUi0w+uTYxqgT9sP8qyRIBIgyR8SWXKg+iXb04ZzN6cDL8VYswWnTgzoD75nqNrjoQWq
	 DmdUMpW/gFsYJt4Aec7teZTrfHMkSSgkWlMRs/DimAAkKhOVJX3xvfa4Kh2vCfHN2emZI
	 bf+bZ+hgzLmtNx7zlQbK497kAiD5NlLZtyfwlwWVoF8dtEFxYagHmYJT2HgQpGVnUURpR
	 hjL6ntLSR3KIAW4mrc0iuAS0efNyrZCS7v6QIP3vC/6T/SueVrqzEhqlaDtZ6fl21m97F
	 aCUKgWJucDr5m4yKCwd3qvcv9QxlRfmmDlZlfnEDkc9ElSnNWLwM7NMwhCukTq+I4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kooBn0b4;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82995606A32F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82995606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kooBn0b4
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so4944043b6e.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274878; x=1797879678; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=kooBn0b4b+Ixqd6mlKrx8ZNBZ+KHmZEOTV7VDN0W8F+J0T7AZb7iky5MWzRUx0r/kg
         dOFUPmV54qeFI9YpuaAYZU0xNOmZ/G9vpW5aQV4xVFTLGS2BDPUl1qgQWGD5IbIm1N/I
         QfP9bap3c/KuUG++2Db0gCCqQW/nrips8hyWLuHiNqERLfCb+5RyY/0vdir5Y0Sh2HYe
         CWi7OmR6VbPl/umCmTbfo5d5qEHL+BIrOgI2Xta6ApOjq30BCJbXocZJhcSJYrmwBSoV
         EPywewQi+Q1+43bmwyEVq4OgHVxPEm8uJadGmsaDAAJk1Lojq2uMSPDLf/yZZ8vGUxVQ
         GBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274878; x=1797879678;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=KKaaWwdEkIu4FPN1IZj0/u0POtIxdt1/yMx+9CYnBw53BAP8yeXLWB0ZBACvy3Xkyg
         Xrt916FzASI1T7alpotZIHUEQ80YRmQR55GjqW+U7XJFy+7rC4fW9hB+628r+adxH6gS
         25jX8bNLN8/svIUDHT1iOrJMeIjyy4l2QOYl0PLNnFRSMPjoQ23Zjd+UgpOGK0VS1+ZC
         UQ8rKW5tQYS1BqaAGnxgAtoFy6mpcmP49IfIKUv+raOQkAjJFPOmFw98+DXikKcaG5mk
         qn3qmiZ+N3n9JufkYeCg5PUroGJ7I+swnd94zycBiR3mmvq3R09jjmZnlaKX5cXElQPo
         GfKA==
X-Forwarded-Encrypted: i=1; AL+hErHr2K2fRUhpLCsdQPvtEG4rvd7tDXmerMhfddMtChU4oMKmPm1pveESEjwjuq6lmEkWPZJwB5cd2+3BdDCss3Qz@vger.kernel.org
X-Gm-Message-State: APuU4Z/HWZg10geqd1tDXox1EnVt3DDfiQk44KdZ7B9qTmOuCvC8y67N
	D3XFsh7fwTG8cSfJNMYqdVAHaslcNSc1ZYPKNlFODg/P0mvJz3GLbvYNU7Rh/5AZjZxDeZSZqkp
	GkXLhD+UuGQ==
X-Received: from oank18-n1.prod.google.com ([2002:a05:6871:ebd2:10b0:4a6:d38f:a0b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1301:b0:57e:b7c8:aef
 with SMTP id 5614622812f47-57fe9b79acfmr8276620b6e.44.1797274878096; Mon, 14
 Dec 2026 11:01:18 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:10 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-1-irogers@google.com>
Subject: [PATCH 0/3] ARM/arm64: dts: broadcom: Add Raspberry Pi AXI PMU nodes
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

Add the Broadcom AXI bus performance monitor (`pmu`) nodes to the
BCM2835/2836/2837, BCM2711, and BCM2712 SoC device trees to accompany
the Raspberry Pi AXI PMU binding and perf driver series:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/

Patch 1 of that series (`Documentation/devicetree/bindings/perf/brcm,bcm2835-axiperf.yaml`)
has Rob Herring's Reviewed-by.

Each node describes the two hardware monitor register blocks: the System
AXI monitor (direct MMIO) and the VideoCore VPU AXI monitor (accessed via
the Raspberry Pi firmware mailbox when supported by the running firmware).
Nodes are enabled by default because the perf PMU driver performs no
background polling until perf events are opened.

Tooling & AI Assistance:
Prepared with AI assistance (Jetski) and verified by compiling the
affected ARM and ARM64 Broadcom DTBs with W=1, validating them against
brcm,bcm2835-axiperf.yaml with dt-doc-validate and dt-validate, and
checking patches with scripts/checkpatch.pl.

Ian Rogers (3):
  ARM: dts: broadcom: bcm2835: Add AXI PMU node
  ARM: dts: broadcom: bcm2711: Add AXI PMU node
  arm64: dts: broadcom: bcm2712: Add AXI PMU node

 arch/arm/boot/dts/broadcom/bcm2711.dtsi        | 6 ++++++
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi      | 6 ++++++
 3 files changed, 18 insertions(+)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1.987.g2ec0ab4260-goog
