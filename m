Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486448;
	b=tI5Ac1y4aivqR0pz0ilZhg0CYVxv+B2WFHaTWPozqsYW3NH5+QGF5nF4czVoJrww1P7G
	 lBN2UN4917EB4xH83q0hw1a8RWCg6aQsPFXE9G4pxBkgN9mRgwSWgn2Cdn6grhR5uZnNB
	 bVyOpd8SP6fGIgRpymODplugoGaeV4CGLfHK6Ge+ZM5Ij+dQ49Ujv5M3dYm7QsCswmJVD
	 qwCUAn1pDS28zFAgdSSKSaVr+6qC8ksVY1FgOaEM6TGa3bKiteb+F/J8CRHn4+nBY2Wz1
	 +WjgAkPpZY2kJZjVWrhNi8T2CdH2QhyJU4Si1NPCt3sOLLfZuXPys0eZwcQWcwpHtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
	b=4nfxm+bKghL29WMcG1aTwV+j3TSNGdVSc0qH+Y+BcSutikYml68zaf+sBFkEKjFOBQ7w
	 7kl1ZNAAC2Z+y1QvAfGr0d5IeiKEWnLZ0ySoXcSoV3QQNig+nNTzpTlCiDOjflDWUYEdj
	 XOfc3nTAIAOC/Rbcvn4q5ey5Xh8LhFTpWRz5jVY7zufYq/BWeRv067OSiODhmtgahG4RR
	 KT/0fEsnr4AZNH/vNJQZmtW6FBZ9nk03eu2CMrWBALqB/tpjscQ841/xR2SGUbubpFNXG
	 GGN80J7avzkvgO9kDUSvt68a9zWxnBPt0MCsVJI8ndnFnHopvV19srvoOGKR6zhN7jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awtxhZIk;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838A0606A324
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838A0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awtxhZIk
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so463576c88.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486448; x=1798091248; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=awtxhZIkjSjaz+a03cokP8y4gma8m8WBSeGlWcCBIX/b69QvTtl7FUtrzRAEgLqNke
         N8twSAoxYjO9lUUNu7/FfYjlbxD5meA4dzwJ/iiRkDhalVOAnCsTJW1dwE0ji9avcHjS
         eISP5bwMsbKi9WJJnLzJTugaJDQaa/wy1Oi/4VRqOf0esrsfOjYak75hjA5tKfXfb1j0
         exG2uSKbIOiE+sB/294HA0VIrHuVPzDpAvui9b+GtoIocOUu70F5yD8vJfEVked2GqLd
         hAo1vyqMKfKf2Fj3e5QD8qyB7rBDWqZbXv4PVNN8CrshA19MemzG3JScfl8bwN2ocJAF
         vvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486448; x=1798091248;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=tfGjwqSGb/8p4DN+/iOj4kwz66zvh+Vlkb8PBERIlqyhtApK2iPGuyMc9c8DYYLLGO
         o1prpws4P4ojuR00PboxodaPjYD8VWKqrAfFsUbciSqxJ9+okuaO+Nt8RDiuX8TE4Evv
         Kk3pjJbVfEUc3ZX6+N/wuYk1BJ3Y7esybujEAQjVrZhrJHxZzRNsW5ZDbr2pFAXJvE1o
         vg0wAumEdgr7lFOPuwsmA3YzAHAq4da4MhWcFzWt9lQfghwqroDrnA8uFQJpOBPUkP8L
         hw4wlIRxLyPVEfmZm7WZRUsdhsmUKhBCRuIsiIPXrmKGoDQiE36LQQ28I9NcZRM92f3M
         k1Qw==
X-Forwarded-Encrypted: i=1; AL+hErGC4MOE5sdmXNrKgiTJjSVdAi8sLKXIp0H9GJmRa48dfejAamSWrDKhHIa50rnrCFMOy/Yy5SU9cGZt9BvtfZXW@vger.kernel.org
X-Gm-Message-State: AB4q+uEt9zKj8u7LIcPJT9CR45OvHuE4b3Tfl3086lhygCROz3O3VwKY
	TuNcw/Ge1DR+FwF2Pqv3sKNe4sbq3EuuAWn3Z906lA42cUylgceUymG7LMf1AQQiWM5wz2oe7zX
	m/yqiNvzw8Q==
X-Received: from dlgx7-n2.prod.google.com ([2002:a05:701a:ccc7:20b0:1b6:2474:edbf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:695f:20b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1bc0a40d5efmr702912c88.7.1797486447189; Wed, 16
 Dec 2026 21:47:27 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:25 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-11-irogers@google.com>
Subject: [RFC PATCH v6 10/15] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

