Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490065;
	b=KJj7vurNbYVuahAEiIVOWnTNKS7tPaXASjgRkK9gZ1Ri1zetr/2YCBkUjiFTglkfwlCw
	 yPa2a6sMw/wSSVqRfEtTsEdNZ53AB+igI7dyAYAO8KSbzwYCNXyOnCkPkO+HCoMSZXQil
	 l8+cpfLJ7Eb9L4M7vikHRXu0w+XaNEgiyeD4uteXVaDmSZicQuY7J4Z2rIX364TQaAEff
	 c0qOpym4VRljYyZptiYXxvV8DTTVVFqV1+yIwUJUHHpbxJVeCN4IPVqPeXuQkQyQuTKGo
	 MiexiouUBeJo6+HN4sqnNmkdxjuT2QazPOy0HCWpzAO8WDey/4pKbfUtNcX2YCWD/zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490065;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=CJxEDiwQdND90CFzkI6BgzDM6Ceko24nbX2FzhfQw+c=;
	b=oiYB9bY7VZGmZ7Y+U+QOP9UQspSyVpduLAFf0smrF4ubAmlh0ggMqw1GWro6OX0ZlnwD
	 acB+VRIeNuVP8VZ07FC7UXU/wSMk1IohseH3otHRzHVG2c2X0c4QpYJj3AlYdHjTrayJk
	 rVXrdyBbcsEjY5pSAtXrHm54tizcVjqiRB7k8Y3B+YUkFG8jxlorLyp9I0feoTyZGE5KV
	 1FcojPuf6NhJ96z9S7fIZh7xEAkzOFGmKYiZ02exIyy6NRBUE3Jy6iS5yM6zjYnrZrJQX
	 h53wLBcbf6aNc6Tl0owlSfQbih4gWTWHl7xvWFbFxL2PXn8yg6cKuHB7nytWVNjtOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rK2PUzkC;
	arc=none smtp.remote-ip=91.218.175.78
Received: from out-78.mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA26E606A335
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 20:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA26E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rK2PUzkC
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QQZnAat8Ei4cfuF5sPwxezC0gQhfOwV35R55ujgIgik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490061; v=1; x=1799094861;
 b=rK2PUzkCJbaflrWJ++byCfqS/jZIUDgZEZ3b1a1OOh2+CCrd1s2EzMXCrxkdwKWh03oSt1e6
 1jRAsqK00TW5zp8kpHzZQ+qZta3Z6kIoSDckfujEBI4dHRT+Sz7Pl7lJOSSC8PrHI+i5WdNpopq
 blB663MNXtgE3Ot7ha1BYMrE=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id ecb2f04eaf8c77f6;
	Mon, 28 Dec 2026 20:34:21 +0000
X-Mizu-Trace-ID: ecb2f04eaf8c77f6
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Subject: [PATCH v2 0/8] drivers/perf: riscv: Fix various issues reported by
 sashiko in counter delegation
Date: Mon, 28 Dec 2026 12:34:15 -0800
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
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
X-B4-Tracking: v=1; b=H4sIAMfHMmsC/3WNzQrCMBCEX6Xs2ZVka0rx5HtIDzFZ2wX7Q1KDU
 vLuxuLV4zfDN7NB5CAc4VxtEDhJlHkqQIcK3GCnnlF8YSBFjSbdYJDoEi7jE53nB/d4lxdHNGR
 PvvWqtjVBkZfAe1Hca1d4kLjO4b3/JP1Nf5NE/yaTRoW6VcqYG3vVmsvIqz26eYQu5/wBDnxgw
 rsAAAA=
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
counter delegation series [1] merged for v7.5-rc1 (riscv-for-linus-7.5-mw1),
as noted in [6]. Most of the issues do not affect normal operation, but
are needed for correctness/spec compliance/avoiding unintended side effects
from misconfiguration.

This v2 includes the previously posted rebase-regression fix [7] as
patch 1 as v10 was already pulled into Linus's tree. Pre-existing
SBI PMU fixes are left out intentionally and will be part of a follow-up
series.

Tested in QEMU with OpenSBI across SBI and counter delegation modes
(non-retentive idle, kdump, KVM with/without SBI PMU, SBI v2.0, and
legacy perf_user_access with/without Smcntrpmf).
RV32 changes are compile-tested only.

[1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com
[2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
[6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev
[7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com

---
Changes in v2:
- Included "drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase" [7]
  as patch 1, since v10 was merged into v7.5-rc1 (riscv-for-linus-7.5-mw1)
  without it.
- Addressed couple of more sashiko comments around legacy mode filtering.
- Patch 7: gate firmware events and format/firmware on SBI firmware
  counters rather than SBI PMU presence (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com

---
Atish Patra (8):
      drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase
      drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter delegation
      drivers/perf: riscv: Fix legacy user access with counter delegation
      drivers/perf: riscv: Reject raw event codes wider than hpmevent
      drivers/perf: riscv: Fix counter state inherited across kexec/kdump
      drivers/perf: riscv: Reprogram delegated counters after suspend
      drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delegation
      drivers/perf: riscv: Unify counter mask lookup and fixed-counter selection

 drivers/perf/riscv_pmu_sbi.c | 343 ++++++++++++++++++++++---------------------
 1 file changed, 174 insertions(+), 169 deletions(-)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32

Best regards,
-- 
Atish Patra <atishp@meta.com>

