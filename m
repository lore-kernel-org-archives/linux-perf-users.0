Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486802;
	b=wcXz4p6tIDIgkGr5ZMUOJ+g37CqmRkmWfzFMFu0aUIx/+u1nLIMcDA1Vu9yF0VayWK0Z
	 AW+EyMc6k+urxovYZ4SUW9SKgYfB/k8rzjc41UCjOtSiroIB7AJLkiAt5HoQpcyzgJ1dN
	 JeuwYShefFQesVI6gZ3VpffPeC9WAXfpzkkTyTYjpa6t1EXtlcsezD+uFyXrRvp3/BIKx
	 O4SbfbV+NXsKJiaLIzpzUZHXEgd0g5q4CyUFZH880Y8z11hewi7N5d1q+/FDx2DgmYJFg
	 jz6kFqtKQuVkHbiDdHvzp0+CaFJjrHQ1kM6+KqtvVxr+txE8Zs/Nc7rLnDSe6Q7Q1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
	b=nTzVVDMqtd8YKZk8kmhB4cxIHh6XbO+POpQzeqPQ+viPVxrEu+PA2x/GsQF1kcSasC/Q
	 ONxE1AEMn0gnI+IjMdTBp5LCMc2/KQNlG+T2dt7b8qDKavBfZeWPbBSivRWOvb2eP9KAL
	 emnYM+jPpVbeLxm1wYUarpgFxpQrW/7mzv0IK/oe/zBNtqghI+MKZyaKRSi3+DiAGx4P7
	 0iAE/iIk6X3VNtKiGlswjb2ulyp5RM12kHMp0YTatq+QKxu3/bPXj5OHaNvoIm2FpG48h
	 XCe7UoZK1L22IAx0bPvSd244GaNgFTOM3B65939Qsfqp3eqDvoG+A+Ds1+xIzXj0yyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFCLaPg;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD7E606A338
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD7E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFCLaPg
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587df8d13so146802c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486802; x=1798091602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=YiFCLaPgEuSQzlxPSMB6xqFKvHGKhj24BqPvY0KrKM44ZQDk8yX1a6Unf2QGfdXLgG
         310mPdQ1ujANDWPI8txQXXWIb4/4NPjBT51JNxeCrorf4uEJzIR9noPQq3BG320nvT8K
         ABRUQR7NAPkI2ykj4ibz3rqCvrRHwAUjzO5ql8s3pPOYMqyCTs5qOc4mmiQWBxAc5vlA
         Ryii9ZGyjpnG2zsLOTFU25YC4Pt3TEQm2+U+geENfnNNzU13zq+BYRGDh4p9qVqAOH2K
         7jCjfBLnuC8uIPw4AcRrWDnErcZWzErqZYjdKBSIxwWmckY4bhNgW0HnCJRBAtjUAlN1
         czXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486802; x=1798091602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=jVr1f6cjEp0hhvceGepwYyXCI1Jphn6fgLyIucAj/vUECK/NxgYTvLSn871BlKUziq
         f8nXaodE+BnUs7Es9tBF7EA+qhvfYhDW7QVAOXrWAvWWwdCdNinBFvv6Nu+lDxWvmRK7
         bUcAOELe0FVKcw3bqVGH5mZl8cjRa48Gs6od5jKPcN6c7b/KWHJ79cLNi8+7XjC/JY+p
         IfQSOkGtp77/Nkg9geOixKdcg/QZMXvvwipiaw0ESdWdF7mTesz/ppdikIpwcMQ5IpSX
         O/YbJC4K4mXv66Dcg3hsLaKzoSsMOQYH5M9CxBmtrO/SxdUmiRy4oK+jzjbnS2zfOIU5
         KZDw==
X-Forwarded-Encrypted: i=1; AL+hErF4Q91nqE+i416cG6ZgSQjKUR3SPg21J6d6BQ0Z6bDT9M7vi/VXyAKYKE6iHMZgREPlH9m4bo8sz9O6P7WA6ImY@vger.kernel.org
X-Gm-Message-State: AB4q+uF9+8bUSwk3Jw020vGX1bKRD0QCBlZDVh+4tAIHNLUKaAMxo/Bn
	NDuJEnO+4B79n5sZsuSSt0LhtXc3lTqlFrRxyd1vn8ywydwrMezuBSMAo4QR9Qu2xYmlopw+HOg
	YfO6vWVNxuQ==
X-Received: from dloo7-n1.prod.google.com ([2002:a05:7023:a47:10b0:1b7:716d:d47e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b195:20b0:1b5:aa3f:5eda
 with SMTP id a92af1059eb24-1bc0a9dcc3bmr687314c88.13.1797486801494; Wed, 16
 Dec 2026 21:53:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:24 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-10-irogers@google.com>
Subject: [RFC PATCH v3 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index efab106fe510..f3375a6beb4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9495,7 +9495,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.98.0.rc1.299.g237ac43ce3-goog

