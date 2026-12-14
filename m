Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223048;
	b=pVJJYYahUIu2Vad4AUXFI3DPCbyiSpN481NoU0XvmY+/xBLmjGtY1j6DiIZXijULUln4
	 V+XejhQSknW4T0m42YWlZDPe/pROaps3EabHpHj9T4VR5oFAESYI8Uf6Jr+kRrMEbBlGM
	 pUaWIhAZdEKAUpECwQb49nTxVaqtFNS9rEvFvw7iaXYb2LAxNyebtpzL69BgsRFjclZFy
	 ffCZkmk3j3JdVkU3OPWrJTwvtgry3EKkpYfuVR/ywnnYLvbjzqM1sMIwC+auBvR03iqGQ
	 2VvSXUV3iRwLf+tGakfyQP7QsoLyXZQ9Y8r0DCvxRcS09tzUr9Qdf8RRJUP1olk1Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXCZLAyB7E9SquBLkcOtt/V4aEaMoAA0YCtTg7d95/E=;
	b=TJqGS7rewgS3cJD5WoEqhimq0OreA0abOCIyZdfcG+SIGE1ZszL1kKxHUtsPWdTN9xga
	 NgrTEvzfhbmtI+e7FzNINLsYpmDnjQVpPNbYwVZWWLFo+qTT5NGJPqT7IH1wygp2uqvpU
	 aaVemjeZ9lGFafEeNtQIh/qZ1rFE7WtR4XkotsLQljSdvIyg5ejOaofM/kjF4Ln2GInpo
	 0GffqSf1MdWyjuMOFFgxJXMMEYP7e7sjSYfDw8NMSv8O6BVYc2nruyJvraI5hdEPGy/y8
	 ioLbTE8I+HVQ0wqKyTrPiWYkl02YlBC4ozVk7f0QccMGISin/By8tOpKCEXPvcJNAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTKNGsxx;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ADD606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 04:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ADD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTKNGsxx
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b271e573adso1186244b3a.2
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223048; x=1797827848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXCZLAyB7E9SquBLkcOtt/V4aEaMoAA0YCtTg7d95/E=;
        b=lTKNGsxxRq3bqVz5jaNwxeXB8H1WuLu/Kl0w9hBYCTsYxgob0B4gQNXH/O5kMTBclX
         Kefw2O2N3SjVi/v5s2V12p596t38FhYG1GKa7JuzR6CWTrJYiX6EKtVsNwkLzfAVVWEp
         UB/gqRT86CFMFjyLmCQctSRQu0iU4KiSqcbQFVaYkON24HPetH9m9kQXwzYW2H3uJYJ1
         8gDtsfBcXZ/VAHCXRIe8hQ1RKlS3SdJ8UacGgJXAzI/gZXbpq5RjB/CA5ZBERfoGnYC6
         uEHJ851yilS510Kzt+cfJhIMR7I6uZPkOys2efShBmv37A0ah19R2woQ5rIit0i0OQIT
         fXHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223048; x=1797827848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXCZLAyB7E9SquBLkcOtt/V4aEaMoAA0YCtTg7d95/E=;
        b=nnDe1gvbFIua6hHy8vZqOToui8pij7CMUXom9n1mMkxmQfzT1bgrHRFtoYjKc/yGcf
         KYIkk11brgO7ajg+eRKUNc2oV9/Fv+K+E4D+qKdJnvTMhsM64m8iFW/pcHjew3pag5+D
         8nYFI8HUBIlpaN9aG6rcpTvi2gZd8XdYkLP5nwPf3r3vV4eSFDianuuRLx4r0/uvoPV2
         VcipKwved6r+gZkQp0j7wRu+c3rf+HmS2zwuG7E6qNEtS4gg+o35YhcwwNJdIHWzrqpU
         4ppzCLwwyiuuWTYVh+Iq+Mcin9jHtMkviwJMUx3vjeSMVz4WpaBOjJ1ndabyoRe0B+nw
         kqjQ==
X-Forwarded-Encrypted: i=1; AL+hErGy4++X7meJOCUzLtAgdm+vdQDsC2eg95SqAQGUcuWyGLmwAfyxrFpXt802oIkKAqcfGDLYRBKqAdaxHyRW5D8N@vger.kernel.org
X-Gm-Message-State: AB4q+uESRVh8CLlevidIvw+hLe/yqrwDCAt6LaYDmsOAUHARRkQVN1hQ
	XqOSTHNLBbOAAw5eqZMvSCEfPgdScuGm1FRspka+Zuao2AHolQrmz/PF
X-Gm-Gg: AZFdTZd5DMQqzzgwJv9KI5P0ruKIOYkons54q/gTiLAqy10AttHXmJCyAxRcC72ZbL0
	tIMQ7KWwsgI2a7pdtbND42h9cfxrNVPvhV3swL3cMd3PxH1oC34zWb1pFukrWkS9sogMMqTPwZ8
	mDP06Vu5MykRnSHi7l/65KZwQxVo8+X7PLkOoBUj6qeReTC1FP9rD3acGZ+f9NH48+XksCHWtHl
	D/jA0jp76IlvvaYECtDmV6SAcDBUMPsSg5wcUnuIEo73wRtZWZkgthAcA0FBUoahiqJdNd8EDlB
	rffz8hrD2DttG1UQIBVFqMqd5OULPc79uvvVoj7y4bfOGwpKoVvhEq8hvxlpT16nUgCO2uplk4p
	RZuMaBVK4CS6nwsaIA1UtJVhocD6OBM8KYdz+2SZoOHVsoFzVTlEq/9ZYaABkirU4t0KjsON08b
	LaS4yxX9dv2ozLpidjlmJRlzO/+TnJ7Eyr4c6axmPhSy8budKraIfB4NSzcvMQAhAGQpIHfDhi8
	qDH3uHdrOmGsISQgQ4E2yE60/Hjyjv3v5WHqduOWjt7fX7q14uQ3hKrNzkCb+TqqyFNFuin28Nr
	uNXYIhTxtHVs3M1BNjvvT0j6KhidYB4Aa0ImUc4Igudgwmv3vAWknp6mRxBTbU24Dji8QdtoVkG
	Krg==
X-Received: by 2002:a05:6a00:22ce:b0:8e2:32d4:7327 with SMTP id d2e1a72fcca58-8e9e809c99emr3808248b3a.7.1797223047527;
        Sun, 13 Dec 2026 20:37:27 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm2369044b3a.57.2026.12.13.20.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:37:26 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v3 0/2] perf/core: Fix kernel page size leak and espfix hang
Date: Mon, 14 Dec 2026 13:37:20 +0900
Message-ID: <20261214043722.109440-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch 1 stops exclude_kernel events from getting a kernel IP, which
PERF_SAMPLE_CODE_PAGE_SIZE turned into a KASLR leak. Patch 2 fixes the
endless page table walk on a bad pmd (espfix), which events allowed to
profile the kernel can still hit.

v2: https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/
v1: https://lore.kernel.org/all/20261202063433.279947-1-ljyoung04@gmail.com/

Changes in v3:
- Patch 1 also filters guest IPs (Sashiko AI review). A guest in user
  mode can use a host kernel address as its IP; I confirmed the leak
  with v2 through nested KVM, and v3 closes it.

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer(), where data->ip is
  set, instead of in perf_get_page_size() (Peter).
- Split the bad pmd fix into its own patch (Peter).
- Shorter changelogs.

On data->addr: I found no way on x86 to get a kernel address into an
exclude_kernel sample. Breakpoint addresses are checked when the event
is created, and user mode faults on kernel addresses don't emit the
page-fault software event. On riscv and powerpc that event seems to be
emitted before the kernel address check, so a kernel data->addr may be
possible there. I haven't tested this. Should it be fixed in those
fault handlers, or with a generic check?

JunYoung Lee (2):
  perf/core: Don't report a kernel IP for exclude_kernel events
  perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

 kernel/events/core.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1
