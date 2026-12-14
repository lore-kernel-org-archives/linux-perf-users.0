Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291426;
	b=uM6/+GOu4ohSpE/TdT2LTaqj76rUi7ohcRQtteC40NcXy1wPC6a161qO8FXOJAiCW74V
	 3yfjLw+DYYgWTpZonf0tYc/Bb2qAkESUOr2mc5b2OyWUdKf6pScGZSEI8nBJ/99NQb7rK
	 AS6EZYtSl+wIlVHUj+XES1h3+10jycPHFPdYvSJqXUplGbtlzD/ya89/hugDq6Xju7vUF
	 O1GI6/ECgTYWzJz8zm/MnHQLt8HhXGhgKxgKWNDY6f4rEp4RHQJNugSCLHembDvOSbrO5
	 Acf1HEhA9PNuRfUBDyW2f6TSQEzaQCG2mH+QhXmKGrQnjkzBzbv7VDUL+KvmNA8Ogew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
	b=u5XXbdJtNwswNUMnf4UgBcFc+1Sox9H+VQin0nSjQIKCGbvTai+xzDcwb3l+ZVvNXsMu
	 m/ORKBmpuo2mwktuv51BFAQMck4zx4cEltCWbVxtnEbz4ylfzW7Vuf1Xqss42BPSVwFnU
	 iLq3jNAgLFlGHE+JJ0cM/LJRh3UKP9mXmUb7gSuKcM29M9gHGUwezpOlaWRDpS0RncdLF
	 wCDoCWv970trAM80nLtXzkIgbBnhCgdWOr134jbKllpxTC/MvXZEf4ZqYLrCavQJkNdoU
	 DDpW5Mrgjm22ho1IkJiokfAtXdxX3EoGOOHnWHK6w1ASIALEyuA1eN9hMajV8aQ7TVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbyVgfl;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AD4606A6B8
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9AD4606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbyVgfl
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso104196c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291425; x=1797896225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
        b=cJbyVgfl7vJcV9QUbc+2SmplBV5BIKSCw4RTUYjhzwnvUX/Nxa9kTJRtP7iQu5hDZh
         AKfcPw/3ObjBxnvBkZjcbKeeG1tJPVeOUJLjr7Qi1jGO1FIkp+0UHHJC50tVkrcMZTm6
         adUaL8fuxf1Tqvd0lVWAIj4yHApx1g3PXVzo3kNKsEOKg2mqJi0nEdBmuWP4/6ABi1Vu
         RcRDfx4prT/04lFUdnB0rKMrc9ekaXzYbMMSNWP27XSQ5ygXMnAs8TgrWXGEaQ01i7Zl
         j007wOqd4YYKKTy5md6+INXtW0fqLxYLAoY9QERqRgIJfrjN54tjVkfKGXl9Mfprw8h7
         zzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291425; x=1797896225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9mrjKmsSmsv5oV4kzV+Uj2FNxoYo7CMrjA60VerB4s=;
        b=Dq7xX7+wlDPpj38MAIXAE++FQWnJT1fY9tguhdI3KLBzDWqCOwYtx7ZiU8IDF17FR2
         9ictmWUjl+pl97PerehBGzn1IaUanKm5/sSjYZGBSySEVQEkAEeQEeyva2YyY7mntbPH
         Zpn7NFstKjzQjrvmW/7XKQwekF80VpO3RVkxCDs4ewsw7sF3DuXk3DdjxckaCekscSH5
         JnlS4zIfxPCIuouCIREo0n+fgna7ymDzTBAATpYT/EIK3HvyfUB9TpJ/tj1/RjTEAh0I
         4lADBPmjDIs/SEEKopu6V9Ls2AKRHvSwtWcchv4HuwsmS+INQMulR25rLgOCcPkpsFzf
         cZbw==
X-Forwarded-Encrypted: i=1; AL+hErGs881kReBCczm7GCLN4YLh7OifageEsE2iBXMMvrygtePN73TxMqnYwYCbLuoMsSu4xX9YQfP58gqKwf1RuGla@vger.kernel.org
X-Gm-Message-State: APuU4Z/BdRbru5fp4Uw7KBE4wC4vwJUyA9SWLiC+QYPGao16v/z8oR7n
	Qv5y9xDrUy0jPuUb/Swi3+HlmZrsa9zGJNs0kP/gSC1LJQVvmivuIVgkHPz9UhURNRIfY8oFwG7
	4Xk1ObMUEow==
X-Received: from dlbur21-n2.prod.google.com ([2002:a05:7022:ea55:20b0:1b5:9bda:4c97])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4185:20b0:1b5:43af:1bde
 with SMTP id a92af1059eb24-1b6252bb92cmr5819603c88.25.1797291424522; Mon, 14
 Dec 2026 15:37:04 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:22 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-10-irogers@google.com>
Subject: [RFC PATCH v4 09/15] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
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
2.56.1.987.g2ec0ab4260-goog

