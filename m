Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678934;
	b=sLCRGpL37cgWdxQi20Ho9pnnooAaWKik5WVDkb3puG2l5FDWDoZ/iQAHk/jSEPPCbK6T
	 KtwA2tyDm/gXFansjK1gye5VvMEWYFPRNVd+D4rQD8ev4AiNf5k+3DINeY20V+qGDjONT
	 gUSCnGqBHThOy5evizhwfrHIeDUgew1Zz0ewZWWsvNgMsIwRZPNoYqVL9EXOI7+UMZStK
	 MNQyFIVZsR2sVPz3OM3Iu228ATdKhT5xB+MlVJsHYw3YdDjt1MZRLwCXt+Whmn6Ej2S0B
	 yuzN4cBmUo19si1SG6lyoh+SM/H7nI6iGy1NwmJQlzCldfAtxKxvW7vdGfUnM6MjGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
	b=FyIeSh4G2Lff327scIB/leuB5xHT7yls8ovk6NjP/HRojxhkUtLIoaiqZiOIWqIi/VEL
	 N8LtSpmlV3FNBHrO3wx2Vqfdn9CkxFT44QsJCaCEZKr1Kx0wSw0xB7Q9ydZgYUPR+n3g9
	 PVrvj12mPuHEvh6akw3RUwsmgWz8OT+j3PI+5a+47gX/alU8bng8iGdQsz9SjN+X+Zo53
	 8btuy4WfKQJx3atr+iQ9XZwQGgCucJzygkYu3ubt12yLF11eXfWfrgqdj6Tzwm0jZ+uEG
	 9yAK+Fwrgt5enM3pCxHUuUKI7BW4lgYK0MoirTYzGsEC2wN67UTH/yfngMSwM3uKqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H+pdctpa;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B065E606A6AC
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B065E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H+pdctpa
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71ad76c01c1so4106320eaf.3
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 13:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678933; x=1797283733; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=H+pdctpaZjftPpoYQdVdfErm1m7k/7TzIiaylb7Ey3SQ1fgnjepZM3JKVM/VeaF0gF
         OXGp0zaYIbCOJQx6KSpw8NhhLPUGBjnmJxxsbSjFjQ99RPVWnm/xAl55G7kAqGTsKkB/
         DqSH1E3ZQ09KIscxNAuQ7mKJXLniky1441AvJJq0Ux0BxV+5JIzkagHyxBMNKVj7Atiu
         7JiIUba62lxas46FYLcK20dgBT6PFS7uXFtmsxJAnzk3IX3IWCK+7dUjNneBAs1hmHAV
         iHAbKp/zHOubHuQ4Whp+6KBSDwGE9Gd+G3V9xQii/2/0vBo3UPoH9bPkv0NiE7hzX8EQ
         zbpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678933; x=1797283733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=QAhDiLOVIzXhwsgG8VQCBuA9gD7NYXjmT7aYcrvYu+NvKHQigwO66b4Z6HQJn1q6Xt
         SzxAYDwEWkpAaOmqIRBXaCfqRuayEos43zAj+qCoHvy9zJZQCq1k6GepERTqM5RZEUbv
         P0cDP66C72fIOzDxmWHYpyKw1hMK/4UWSXSSLS06XAzC33ydE1fori6H839eBDIXWxyW
         azNgpvV1V0IohGKc5S5gNE3IxHbDu6J57IRBsSE0o/WaG5cUXpmXb1VzjqytzhTvW7Zf
         XHXZ1Q+b+QU2oEPyjBf/7fbk4kNpfen+eyYHPm6z+CAopYmek6O4KU/u9W/M9T2ur2oC
         lb4w==
X-Forwarded-Encrypted: i=1; AL+hErFLc6NgaGPXxLx1iTdPlOTvQWWx6o2nu9GXVDRQHsAzj7qWisE5Eg9WT+hWAg2T653S00fRq9AUhsIS28oGZa2T@vger.kernel.org
X-Gm-Message-State: APuU4Z+w8XZVtoGimMQUaeLoExAJKSk+K3E7zWQICkEFWcicuaPkbCIm
	7ADZL9I9LvBlXAALLe8UVNW/Ek6UPwqxzWEpFtP3kq6rm4X061nPTYXwuH0VCbx0ocGiOxKD/wG
	UysetKeMRJA==
X-Received: from oatm18-n2.prod.google.com ([2002:a05:687c:4492:20b0:4ad:867b:6ccf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c745:b0:71b:d05d:6a43
 with SMTP id 006d021491bc7-71bf1ad7142mr6570342eaf.7.1796678932470; Mon, 07
 Dec 2026 13:28:52 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:16 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-10-irogers@google.com>
Subject: [RFC PATCH 9/9] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d127c53343fc..dac13a324543 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9505,7 +9505,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.56.1.987.g2ec0ab4260-goog

