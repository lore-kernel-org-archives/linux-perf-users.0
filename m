Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710349;
	b=MDvceuh4KTqTOnz5wQSJCXyTIOfykmqzSk9eWaXkwlQjVuluuS/JxlCXRwuT9P2gw5tT
	 H/T2UxMLvuSO4VtBrMVQ2copSSPEGwyIFFP83pPYuOfAMZ5N1wQOEmDl2swc5VviF7BlU
	 KTyhHKDXdLzw1QGmqxzS4TF9OfL1X5++5bTSq5/SVzDG6pXNUSw9QaUTkCXGBwzvd14zs
	 bhuFXlK6oEBoX5DSa0crwQheOa1QZA15T5aD+Cq/qrYDwaVqy25S0AjImaCJuJEUVUuvn
	 UlnB46q9WiEqaSbqNzxQ78UUZJFb5kvBVPen+kdgpWbKwL2m3AFt56f0uLVD3kznlqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
	b=lPQSDgqZpcwjQ60WiXOf0Q+XMBLDD43noHhGZHsv/Vn4pizr1/FDXNe3JBI3HnYjyqcR
	 dmplBG/V2eFngtRsF5hTfP7O80CO5Hz42wD1FF/JbFBnKFycIjaGzMHQWMWt7YcSw2Q6r
	 gTP1tfu0dz2HKG/FpAM1XdOyM+goix17kERK+gQMNcpgWXRlTy6zjgRwNK5IoV+49DY7g
	 Zgn6eVh2y7atadpcVxtTL73hrEdzsH1g60LIvYfpzz62F3Ql7EWr0xXi6TmvqMUX+z3Tb
	 zn5T7zFRynToHZRCx+UwMPnl0ZBvd2iMUOCM1L0Az8xO9zKLuKVRiu3ffvsD57SpSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GqQDkuXZ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AD3606A684
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AD3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GqQDkuXZ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3876818eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710348; x=1799315148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
        b=GqQDkuXZT1q9ienfUk20LCc0OQf4mnixq/xyevbDsbJzKRloqZ1N4Fiw8s6FMMYvj9
         M9DBOCp1szqrkTnthsfGqJpv0Ff3QPfSmmcin7cmhYmABuYv6qcRhGvBck4VFSljBgRu
         IeFGbFtqll2XCiUsm7KblClTjx30/tc6x7VBD2kk1KxzbRcPP3h0uNVSSaTwCsEpLGJQ
         msWeeuERlWYAENVTFh/CJtaAiZ6XrPw8E/SioDNCwO3oh4bZeQltkcc23Ttg2LaJtXI1
         v3iYkNY3CQueFLbT7VBkHv2lWyKRqha6mwC4JYdn66PujEMTRv9wJUKPAm81Cn+OTssb
         ccWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710348; x=1799315148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
        b=yu2DKBiYCwdWWNsnZRnnfqy0HbYdvClxCHpFl431+iWgqZZl/BdBsslH0LrNqjR+LM
         T6YPslb2l990EugVrwybOP4AMJnUcupGxFOkGJihMOCeRzKJkjSIs5ERsQh7zRn7FyEn
         dYNfQTc98XCjCcwo86uh/WHBeuVIbm8ZHIcevE8c6vMwLRF/DZKwyY3jwkWfgZMt9rRC
         onv7qQve1Sfr1QVh7nmg0DeKW8r5pTux/UT1a7rUq4tLd7iUW8RY4A1HZJp5ChFW6Kba
         qq0jrAfje6JwWiZCGyD6eXDmdo2Jbvh6KsMnh5DMUmWp7D/YyZCT8elSlsDo6zN9HveU
         HNVQ==
X-Forwarded-Encrypted: i=1; AL+hErEpEc3OorG1Dulp3xZ4Tga6Myz3qFGlMuqzFQzdB4mZ8vquE83ZtlDs/gv4aFORIjJ1VlXgd0nYLHxtJQR3OSWp@vger.kernel.org
X-Gm-Message-State: AB4q+uGeCtvgCeZzO88FofF8l7ERQspdk3P0wXG8CEhsYB8EPqXehGu2
	gkdXz0SgjHWgyGinoOXUli+Lqa31703X1/jcaGL5Ie2Yw1ztZfqJ2eedAXg+zUTTm+g=
X-Gm-Gg: AZFdTZetP3GhKwKgzhhi1JRWRKU/CHwwUPbM91V2GRDFcYtm4ZvSgh23XRaLrHeReVa
	ekUBCRAQuOv0VZAX+B3yVTdOuMjvyZ5IN5ha9r63XlfPqOTeLkDafPtuErKcZCWyvfcMFrOqeXG
	M5z5H13ShiC5YltpQy4q6axhCV6a3XUYUH9XaCXr5/5v81rNziy/AV3AjOBS0poBbAgugwnUllX
	IfytPKu+7cWmFZp/jmZillDSDhfdswaDXEnBWLohmfxkcgxhzZ4xnuJNPhf8POXBBJzAUeRHCPT
	gNp/jy+i5yvwPxdZef8FmmY6ygWrLKfSItuAIssfDXdn2WVayPurmJlFCbiX6ZTAzcT9fc446oo
	uRmBGx4F3ohTlfnyp+qFdscUJuDjzO45GzjRQiJbJHZs6Xwk8NLkSie3leizXm68vmDAHB8KjKW
	BlYTBEMEu0CG60h21adYMWCtrNKlQscOaAZDrpAOe7L2Nlesw+BuhWXRktSn/g12TwpF7dlW2sN
	/Ue4QBDNk2NzvZ1NR15LsHoaXx99g/tgucYQ6iElbA9Mrr2Db8YO6R08NBcl12IcHyMB5qwIm4N
	MLqmDgN8a2jNVtJ66SkuDFbaH/9jnl4QAbeBAyS4s6Z/GIsTCmXkc7lGdO1QJp3wFHXkoD7b39P
	pnWljrdmwLmC2Tn/joS5DFISJfBiZ
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr30343596eec.0.1798710347719;
        Thu, 31 Dec 2026 01:45:47 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:47 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] drivers/perf: riscv: Fix PMU counter restarts after overflow and CPU PM
Date: Thu, 31 Dec 2026 17:45:35 +0800
Message-ID: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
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

Happy New Year!

This series fixes how the RISC-V PMU driver decides which counters
to restart after an overflow or a CPU power transition.

  - A throttled event keeps its counter while it is stopped.
  - An SBI START request can fail, leaving the previous counter
    value in place.
  - An overflow callback can throttle an entire group or, in KVM,
    restart a counter before returning.
  - CPU PM should resume only the events it stopped on entry.

For example, if A and B overflow together, handling B can throttle
the group after the driver has queued A for reload. The driver now
checks which counters still need restarting after all callbacks
have run.

These combinations are easy to miss in routine perf stat and
perf record runs.

This series applies on top of Atish Patra's v2 counter delegation
fixes [1]. Patch 1 is liutong's snapshot restart fix. Patch 3 builds
on my earlier throttling fix [2].

Patch 5 uses the regular counter read path if the snapshot write
fails. On RV32 this reads both CSR halves. The current KVM handler
subtracts CSR_CYCLE for both ranges in kvm_riscv_vcpu_pmu_read_hpm(),
so a high-half read can raise an illegal instruction exception. This
also affects ordinary live reads.

Changes since v1 [3]

Sashiko's review of v1 [4] prompted the following changes.

  - Patch 2 distinguishes a failed START from a temporary stop
    during overflow accounting when enabling user access.
  - Patch 4 preserves the result of a callback's restart attempt,
    including a failed START.
  - Patch 5 uses the current overflow mask even when it is empty.
    If KVM stops the counters but fails to write the snapshot,
    the driver reads the counters and checks each sampling period.
  - Patch 7 preserves counter zero's saved value when a single
    STOP reuses the first snapshot slot.
  - Updated Fixes tags in patches 2, 4, 5 and 6.

[1] https://lore.kernel.org/r/20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com
[2] https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com
[3] https://lore.kernel.org/r/20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com
[4] https://lore.kernel.org/r/sashiko-outbox-292542@kernel.org/

Zhanpeng Zhang (6):
  drivers/perf: riscv: Restore event state on SBI START failure
  drivers/perf: riscv: Keep throttled events stopped after overflow
  drivers/perf: riscv: Track counters rearmed by overflow callbacks
  drivers/perf: riscv: Resume counters on an empty overflow interrupt
  drivers/perf: riscv: Restart only counters stopped for CPU PM
  drivers/perf: riscv: Preserve counter snapshots across single stops

liutong (1):
  perf: riscv: Fix counter_idx_base in PMU snapshot restart

 drivers/perf/riscv_pmu_sbi.c | 226 +++++++++++++++++++++--------------
 1 file changed, 135 insertions(+), 91 deletions(-)


base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
prerequisite-patch-id: 204b27315907f20b7380e5114406663192939df0
prerequisite-patch-id: 137c0d6208e22ce0edb7d613e99ab54b5c54a14c
prerequisite-patch-id: 27bdac83efaabbee0fc856ad6cc1457acd5ab903
prerequisite-patch-id: a2b4c648d13ec9ff8208ec0abb66286456e91852
prerequisite-patch-id: 002ee57a7f276b240d7f00f2ccd86365e10a4eec
prerequisite-patch-id: 7c863ef7eb6a5f453a978b8eb72bccfbb0004ee7
prerequisite-patch-id: e65c1846e277f31ac06ea99917b0f028c85d6807
prerequisite-patch-id: 450c9714708f8e12bcff85f12f501f3d9b259f15
