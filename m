Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980275;
	b=y799XVcKLaKPvpOjsm4h0H2xUc/nyjAXFmj+mengUtoIPGwL2EvOZQo7B4VhnZNMYnMA
	 /UqeJOUwYwTv8oQ9GYZDgxlYkKzZn6Ow2KpnDQg/JKGAITppGTy2C1ejlSkplX/Cqbe46
	 1myH3rk5nliETRmC/b9tSy4eM1RvTEIl8Aslfx1y3nU5psOiYIVeFPJt9qt3d5mqpzHB0
	 p4eETjPMqaLDLt2LCVA16iwpIa1pqqMy2uEQJvbTVz8HVI7Z8IsCxU+MFnNk7ZuCQiXgf
	 x5+mQ4/a+EPjVtxdKtdWgJmlo0RXZSDOLScSpo7Ir4Xu0g86xubln6QzKftuh0NPgdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980275;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=gf953cZSQCdImmHGteP/jTuA7hytekTgSk0SxMqSUJo=;
	b=0KZzOi1tL+Ms4eB6oVZ5i8Z9dg/BP7z1yh936htrMZosnyysioMpRZT8YQCwP792D7fh
	 P7dKP5F/etHCJX73o8xnHie6ygaA6JBIWuSWS0cQ0IMCYpSS4knhUeAEHPdmRjB8oN4JM
	 nKhNU6Dnukj5Cj5FIIUfXUm7bPv3yANOig015Mk/gOm27A/0l5bAFR+oqEm/dV2CYg/yH
	 tFFLrRHhcmUtt6N2DHozuxw6yue+Sl0iBp8bGsj47S5vXKpbj2Kq1cfYqpyDdvMTq94XX
	 TCBr+skXgY5DojE/cpkUD3OEnwRJaR3F9TpO6Lc7+rP2T15MuNM32RrI/ZdfRvOevcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uvjhDbAN;
	arc=none smtp.remote-ip=91.218.175.174
Received: from mta0.migadu.com (out-174.mta0.migadu.com [91.218.175.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED5D606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uvjhDbAN
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f5Wq1GBLelv/vlmdViy3g5Rko+KW6ccOr0u/NPvSXpI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980272; v=1; x=1797585072;
 b=uvjhDbANs0kYYqQk8yHPlyPoJ7A9ReiYZgU7cqFlHiiFvJqJ4suCMT2weq+DI9lIG0f9NJxa
 30Wicqw73q3kRJfSsszAj1ddKJ62H9wQLg7RFahBKsI0pacuXiFGJgNmOaDUEMFGyuLutIu/+Yh
 MFXesl+LwNfah/snc7YWLRdc=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9a96aa416689bb0e;
	Fri, 11 Dec 2026 09:11:04 +0000
X-Mizu-Trace-ID: 9a96aa416689bb0e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Fri, 11 Dec 2026 01:10:30 -0800
Subject: [PATCH v10 10/10] tools/perf: Add RISC-V CounterIDMask event field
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
Message-Id: <20261211-counter_delegation-v10-10-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
In-Reply-To: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
To: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Atish Patra <atish.patra@linux.dev>, 
 Anup Patel <anup@brainfault.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Yunhui Cui <cuiyunhui@bytedance.com>
X-Mailer: b4 0.13.0

Counter delegation lets supervisor mode choose the hpmcounter for an event,
but the hardware may only allow a given event on a subset of counters. Add
a RISC-V specific "CounterIDMask" json event field, handled like the other
arch-specific entries in event_fields[], that carries the allowed-counter
bitmask through to the driver's existing counterid_mask (config2:0-31)
format.

The value is the bitmask directly so no counter-list to bitmask
conversion is needed, and because the field is RISC-V specific it is a
no-op for every other architecture's events (unlike the shared "Counter"
field).

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Ian Rogers <irogers@google.com>
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 tools/perf/pmu-events/jevents.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 862b24e0a2fba..bbef8fe3022d3 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -390,6 +390,7 @@ class JsonEvent:
         ('EnAllSlices', 'enallslices='),
         ('SliceId', 'sliceid='),
         ('ThreadMask', 'threadmask='),
+        ('CounterIDMask', 'counterid_mask='),
     ]
     for key, value in event_fields:
       if key in jd and not is_zero(jd[key]):

-- 
2.53.1-Meta

