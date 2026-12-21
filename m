Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861074;
	b=ed5BfX98LoAHvapAMu2iPykjQvWvKHU/KyTFjGyaXuIOiygbBZQVas/GawyRE9W583JI
	 RnMSMrbwy2MT83YadBfvEWmDP0NjOIMVLiNUcFa7xxRDIFgYJema2OENHufdw4SwdUscy
	 WA//IHepH0m9tkOeSs3hibIxh/GWgATXPCBVCEebcoeuD/Lv8ZKxlg9lizSt8QXuPD6+O
	 dpvJ/HRHnArLezx0AhtNxkO4dCbJm28ERd1EhLx3zECNNH0ROeb5BVbXCcgDsfyQx890E
	 i3RITkuKHcWk+n+U8bZTWGKOnvltUbfuNLASkb8feOWbXSsu6kMBjnXsOXJGTsrYmMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
	b=so54MaJ2SiO70gjm+BJSLwc/NNC8myhpPaFFs4ki3BAf+9xVvFhrteAvqVgRgPo5TIhg
	 iiC5YQkMixgoqx25j8DJ+oGdNo18My/rs9ybu18KWTCOSxy5KmcJhdkG369DoQF+njj00
	 Sc4OvtTEzM05LE/DMZIgLPq2hA2r79PWOFIJ0XSP3R7rod8NfRoF6ZgKh+Ypj3b6HoaAL
	 /YxEM+A0+cfp6if6fJJyKUxl8QM66lae581KROCkEOlogu4PCV0TtK/aiXkOaoNEJkoD8
	 Lpg5rGDqbhvSI9t+97Ez3htjuV9GINmOGOug/BydEb5AMCnBBlfx4hHfP85XY0vu7DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF82B606A337
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF82B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2c22so4845365ad.2
        for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 05:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861073; x=1798465873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=xp06NSQkODmKczYWue9+54ceSPIRCUa+Dd89V+HQqr/2ljlANPDjYBDYKYQ0q7vUUc
         klKOzRGUuqjA7Cs0ngtW1I8VFoWw9mJxsRXHHD4xZ40KvSe7sgjicWQ/PQZYjwn0Vd0f
         iyusk2afvxkgcu4dZsBcGzUlVGjwPO3j8OFazLf51UWzjauJBIXA/ACJU+JMucVya8d8
         iHJ3dcABPupdWWfj1RG8pLMkOh+UMWgTvqsmXclbQcn/LV735zfgHgZEkqmHN5dkjlW+
         njkwr0NZ5C5N/AIkqa99K2jR6kQ+6se09YE4nfGWzk9vs9cqwEhwWDLa+GsT/yx7fzIK
         UGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861073; x=1798465873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=Gj3SbYR5HmPMZuXTdjLUysMFg5z6vDe5C1KpQZCI5ooXVk6SYnbLQh9v1RpOF+bbZ2
         tIE0GPsMpTPGXVPBuOPQVV1/QLIUEx2ZdXMPxWR5+kVZ2ssIHfWQ/gKH9xZL99JQhvNz
         FwTMMn79M/tlCiENvVISqmPhfRC0EG5bf8am0XpGx0ex/11clKiEqDm08solBSrrV6FP
         lan7nVLSt/YJYU479ut0tkh+RlmnAcWaro9EUsBdJfzDZT3vddufgMhaqyxiI8/5CiA8
         2yaV3LtSYtnToj4tlQjekg+tV5Bfqs/jJlv5AV+uTs+tODl8780x+TbS5fzhniFgVYeE
         ROig==
X-Forwarded-Encrypted: i=1; AL+hErF5YMPegbG6e3aYTxMjK36jbeeN3kWCAqCHKtub5al+pOdpqyAlBDeMrhCjVXrhvuKGvBfLw5k1sqsXlX4J5k1P@vger.kernel.org
X-Gm-Message-State: AB4q+uFaXod099wLTKi1ntNE3gq0F2NEySClJN9070SgdM6dsgcCIcRH
	B3Vdr5/fnsN8Do3T+xdIpisRMFVIP5nx0XKt2SsSxIaL6zzy9a7qYNuB
X-Gm-Gg: AZFdTZc0eaCpT0g9FFr5RoEGH9uJBXSYEugimNgQPdanCIx9TRb+wOiTFNIA+g4nAu7
	doZvE6GfI4BFhlE+RmetGjbXJ/UCDsp95S1hcB6qBAO0NCykEQLuCNAET4Wi0D7fFbe6wmv4uEK
	1Rqx8SGSqXlpBJVCXap7feGNIKuIhzjn4j3UrGJB0Rggazgyf4L5DuJECgOYGyHiYeXxAYQvCHx
	7HHwNKli37Puk9Cdh3lpQu+A2SV9LOT9Ifb/b1wQT4dISwF8XLSW5JeMI2CIztRE023uNWgRPrK
	LCdkqGkxlBcficVI1frr+7TRUGvBIS7NirbO/cEW54wziVm7epAhBJLW23aDqLxw8fZjWlNGlGR
	HmmxbWQDgjUVhLFcSPWG3DOsfJp3FaCRLxYTnBNxAUdahtonfe0llYJGSxiXNfIXK4n3DyxutV9
	jJtO6WwNxKlMO7szyIDcLesE3DkwZR8nt3Y4UqQj9QyBbF/pGd4OsHYvQYByKjdYt0ndw3vrQeJ
	C7JEiZ4DGog+Es1YnwP3rmmmAGMxhpiKxlfw24VwLX5ObXi9h8mQO1emqzi3HRFnCXjQk93UBO9
	Cy8noxW02I+XL49si2WkLbyCGlECfXD9vI5drjImjYbGe8KWG4+7CKoftFpElaqg5Gpi4dRYhPd
	p+Pz7D5fc/pnWTqhs89Zt3J5BrMOyAoChv3T0x4eYLArU2/+3RFnFs07yKjg0Z7HxvyS8+Hwz4X
	Nl4nnjLHdGQxWK7lMXzWu9TVC5Fb7+x3hvsQ==
X-Received: by 2002:a17:903:3888:b0:2ed:e35b:7ef with SMTP id d9443c01a7336-2f58ccae237mr57647955ad.29.1797861073153;
        Mon, 21 Dec 2026 05:51:13 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:12 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Moore <paul@paul-moore.com>
Cc: Jann Horn <jannh@google.com>,
	Marco Elver <elver@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-perf-users@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>
Subject: [RFC PATCH 0/2] perf/core: Require PTRACE_MODE_ATTACH for stack/regs sampling
Date: Mon, 21 Dec 2026 20:50:59 +0700
Message-ID: <20261221135102.1770-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

Hello,

While auditing perf_event_open() against Yama, I found that under default kernel.perf_event_paranoid=2 and kernel.yama.ptrace_scope=1, an unprivileged same-UID process blocked from ptrace, /proc/<pid>/mem, and process_vm_readv() can still dump up to ~64 KiB of a sibling process's live user stack and its CPU/SIMD registers via PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or PERF_SAMPLE_REGS_INTR. This happens because perf_check_permission() only checks PTRACE_MODE_READ_REALCREDS unless attr->sigtrap is set (commit 9d7a6c95f62b), and Yama only restricts PTRACE_MODE_ATTACH.

I noticed this gap was already raised in KSPP/linux#117 and mentioned by Jann Horn on-list in January 2025 without a patch proposed yet, so I put together a small RFC fix and kselftest. Patch 1 upgrades perf_check_permission() to PTRACE_MODE_ATTACH_REALCREDS for those three sample types (and updates perf-security.rst), while leaving self-profiling, descendants, PR_SET_PTRACER, basic/callchain profiling, and CAP_PERFMON unchanged; patch 2 adds a kselftest covering Yama scopes 0-2 and CAP_PERFMON.

I am sending this as an RFC without a Fixes: tag because unprivileged DWARF unwinding (such as perf record --call-graph dwarf -p <pid>) and register sampling on non-descendants under yama.ptrace_scope >= 1 will now return -EACCES, and confined SELinux/AppArmor/Smack domains without CAP_PERFMON will need attach permission. Happy to rework it based on your feedback, for instance adding a tools/perf error hint for yama.ptrace_scope or gating it differently if you prefer.

Tested on x86_64 (commit 64d0b2eb8742) in QEMU/KVM with GCC 12.2 (W=1 clean, checkpatch --strict clean): in a local reproducer, unpatched leaks the sibling stack canary, and the new kselftest fails 2/6 across 3/3 runs; patched returns -EACCES and passes 6/6 across 3/3 runs (non-x86, Clang, runtime MAC policies, and the full userspace perf suite were not tested). Per Documentation/process/generated-content.rst, AI coding assistants (Antigravity, with Claude Opus review) assisted with auditing perf_check_permission(), drafting the patches and test, and running the QEMU tests.

Link: https://github.com/KSPP/linux/issues/117

Thanks,
Elvand Lie

Elvand Lie (2):
  perf/core: Require PTRACE_MODE_ATTACH for user stack and register
    sampling
  selftests/perf_events: Add ptrace access test for stack/regs sampling

 Documentation/admin-guide/perf-security.rst   |   8 +
 kernel/events/core.c                          |  12 +
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   2 +-
 .../selftests/perf_events/ptrace_access.c     | 509 ++++++++++++++++++
 5 files changed, 531 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/ptrace_access.c


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

