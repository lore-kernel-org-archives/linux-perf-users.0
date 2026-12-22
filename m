Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931985;
	b=41vF/l/rjbQUUeFfyDgjB30tHmvro+c58L61bI8C+zfAAxpTTE7VjkEPfGMHxc0lhQMc
	 ylLx38Mrlt1Hp+uyWiyViLOYAV3VgizzhoDxmN5F3pNYSM7NwRdOCPLYB9eRhfw6qKXtg
	 jQ879m8ztRrcTzmG6Vn2QBaLulwKytc3e+4oyv6SVA8rQHvWtZx19ASP8+7V+uuk4v3Ky
	 ENK66mOtWCAtbTgmBWw1VT98ZuLSntOHA/rprz0itigUYZprowiuIRBvYUy7RVnOypzE7
	 /D/4e0GAQjzAdyDqzsKjutE7KqL1myE+Y2X4p4UYDlcVycIh0fHjgFEWyvTCw5ylqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931985;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=wD+4kZ9eDm3PioLss8X7oJCzxY/uC5B7aVrdT3/MM20=;
	b=cL2zbronDayjtaSgT7tndQSnwOwY9IZ/T2P2HRAaftzZ0/HzsCm4nm8nVS17ZXDCmlq3
	 pyT3gJV9940NIM0ATS/6m4wk4TZWTCBzNyAMHG7uehkUO/Nb/5dI04ECxMd0vHs3uGWcv
	 EeoXYQk91lA8dvdf1c8WgmfCu01LXl/c5qLTudvUVXAUBZ4EoWE05v4z/i438Qhoqqlmc
	 bT/4Xu/gXkybV5xAgyROAGxiicAJEtZ1ApunzIeOAXWR8vWOzCTAa/J3MyDUhuOLF3jxZ
	 N2pU9sIULduY2RoDCJ3bBqdXulu4m/HpQ3nw+weX0DTDFxzGnx41P+5mIZrsVkQCPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SsDjiuIz;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDB2606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SsDjiuIz
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jrjpVcqq1BMFt9YApyqRvo3G7xv4knvExD0u0knECRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931981; v=1; x=1798536781;
 b=SsDjiuIzWKloELlHZe5vXM4n5rAbJwHlAx7MJ7ABDRKSMzOs1fZIIR7e8wW3veVibF4cZgp2
 eY19WdP6Pc6+iDMx/sg6OOGpIPfDyO6M1x9KvxEbHIsL3nvosvD8tT5NQB8BYcok9nDxJ+8j5bT
 1P7mR9INmOpiNPKrK6St4Dc8=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 9f4579a4c86450d1;
	Tue, 22 Dec 2026 09:33:01 +0000
X-Mizu-Trace-ID: 9f4579a4c86450d1
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Subject: [PATCH 0/7] drivers/perf: riscv: Fix various issues reported by
 sashiko in counter delegation
Date: Tue, 22 Dec 2026 01:32:56 -0800
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMhDKmsC/x3LSwqAMAwA0atI1gZs1CJeRVyUNmrAHw2KULy7x
 eVjmATKUVihLxJEvkXl2DNMWYBf3D4zSsgGqsgaMhajqL/x3C70gVeecZKHFVtyTehCVbuaIM9
 n5D/kdxjf9wNDVTZTaAAAAA==
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

Address the issues reported by Sashiko's AI review [2-5] against the v10
counter delegation series [1] currently in riscv/for-next, as noted in
[6]. Most of the issues do not affect any regular functionality but are needed
for correctness and to avoid unintended side effects of misconfiguration.

This series applies on top of riscv/for-next independently of [7].
Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
bypass via config1) are left out intentionally and will be a part of
a follow up series.

The patches end up in a bit larger cleanup that I expected so I will
squash these to v10 and send a v11 in case Paul prefer that approach
as well.

Tested in QEMU with OpenSBI across SBI and counter delegation modes
(non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
RV32 changes are compile-tested only.

[1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com
[2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
[6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev
[7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com

---
Atish Patra (7):
      drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter delegation
      drivers/perf: riscv: Fix legacy user access with counter delegation
      drivers/perf: riscv: Reject raw event codes wider than hpmevent
      drivers/perf: riscv: Fix counter state inherited across kexec/kdump
      drivers/perf: riscv: Reprogram delegated counters after suspend
      drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delegation
      drivers/perf: riscv: Unify counter mask lookup and fixed-counter selection

 drivers/perf/riscv_pmu_sbi.c | 279 ++++++++++++++++++++++---------------------
 1 file changed, 144 insertions(+), 135 deletions(-)
---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32

Best regards,
-- 
Atish Patra <atishp@meta.com>

