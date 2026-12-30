Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620125;
	b=n2MxPpt2aaYyFauvXaijhSX0HoBzVDiAGgBy3VV3VL6ukcHXeVf5qZ6uFQutd9dXzfkg
	 9kGwkqQfWVuH7DSMTNsaupCHGgmwzqIexWrQAemTNmNACFg+BElXetENVUizosFGiCsG1
	 9WYIXNm93A54YYBepmYbGEEMTe8MAJcJ5ev+40+Gjvf6GVe9effSYQ2yX8UY1YUe/Xfwv
	 UYMCNkpdoUFdy2+WUcTabs5u+vVDNSCnHPNOQCy8ou/my7uqqE/COw7k8UslbZyW4rV99
	 V13nAMaiMD3bPsj+rjV+WgLuWaMcWJkqY6J0T0PacC7oW9GWZado0x9VZdSUdmr/k7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
	b=b7UiPhaELyLlCXNeG1thYPrb3z+uiadSUnJXtoo5soT+gl+7U2JwSr1h0vtVaNSQAUz1
	 iUwQo+upYsXSZ77czweGLxdgxXnCTUia6/HJ9YhPh88gkXyWeHtWL2oOJW4Bh9FeI8GlE
	 ed9iyC22l8F8riLFw2seXqYlvrT2B1gQSyCjpxRpJznHqSS1ZDP0l/fUC0G22tuB52XoY
	 qcitAAI6JiTEa1eYD8u/oGLtTOyCRMf3xvp1ey2th7Mwl1sY+wrEwrrLCN53q5Ba/KKzD
	 ccnUEFUaiT79uRu47GAWXY9aoAU/sJwjja++UzcPOrEIAewbVj6YuIbGvl7J8nj+uDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RzRyTEen;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D45C606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D45C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RzRyTEen
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b6202bd026so2299789c88.0
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 00:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620124; x=1799224924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
        b=RzRyTEenmUYpeaVBDWNoydBcH+GOBtgydtnb+bmcS7hL3u0UeeyicjL3FGwpxRXuFx
         ooMSNA5g0V9N8neWLoYLxmPr5nvvNBzo8jcF6fIalXzYxYX4QKI7Apktgpp8mVEgpEIE
         g92wWDSC0+HwbRirxZJZPtXWpfHuUuDk24oPmwrWarzu1IBWfD+HHQdTZeaCDrJ1dhvB
         o0fOwCvIwCVpuIRP8S+7qc33L4zrUlEPVjwg55eeLZlfLaYfFmzxgeyUY2QurWrMYdwz
         seeCoWbQHPl3ZNYB2+lmYw85DmFEjI3vRup/kl8JCZ/v55mUZJoxfmdEvFLNA4OpdYkv
         TXBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620124; x=1799224924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
        b=LA7Ku+YgqBAaIqjY1A0bZI5V09un0tQ0FBYycxRa7FnpGMhy4njBwFSX9e0tk84pnK
         0f1VS+/o7TmNOyGWRthoWnguPXj14t72tViu6ui5A6mzahn6UZeHd+T4dUbrY43qqGH5
         1sIzQYtETYzgvB5F4/ekTGtQ2iQZQ2bCNfvvTq7FIa525mcHTa4OB2ee9hf2Xdag5Wsg
         73stDngDz/C92ytUpjWGV+kb76FGukMAjr7aTMsxHuRx7R9DWXwdhyAFTL9AoeSetTZO
         9n7EUdjNRLDbXkC6LjEEpWlDBlubPYTtoPIFpIi/HkFBc1ltv1NiF1WxCcOxsGl5NMtT
         F00w==
X-Forwarded-Encrypted: i=1; AL+hErEA4dEP1tqvtTX4rymtMYLu0QyqkgmL4p5zheGYBlHYwr1LX6iLiZ7Y7nzJks+LiH+JEr7q2g5pKowXxqo/TQk8@vger.kernel.org
X-Gm-Message-State: AB4q+uELL73HzcAGV6R+Ob2vFp4YrJkBWjeLX39DkuDwCFAItueLiXsy
	8qc9M+/Z93LwDS2ZEfltQPKVQP39DjO4kqoRBpkbiSi7iyHxKg9rmvPWR+gFheEgUhOPgl1dioD
	J0p+W
X-Gm-Gg: AZFdTZeJYKYX9aFdYfkvJRPbx3VMMvF3cr23MA468lp0++xKuKUHNmXNNv8ffuccs76
	q16baOiag7YmkAYlVYPmtAmS8dIKnil3z+gbbkF2+Kn2DgEU3joEKs3YUDEFX9PWTMqevgYrJ2O
	f5CuUej/aDch6c5kMHCGPpVqXildBYFM7DIObCVT0miTc48wWRq+yDPHpt8WNH4TbCLSoexU20x
	4HkNypRbID+cjeUW8GX09IjWFVU4UTGbngvF+3Gi7R1yPl4o73Ny+N8gZp13SWopcO/089DQC6u
	K29I99w5exuh7xbriStUWOVc6ZBvJUx2d5G14ZUDQwOd6R3697R/0dHN95x2NxcFGHgtQr7r8MK
	S9Q8v3yB0jzyjK3F7ly7kMRSa+WcfcjA3VWXws89jCTHRx5Yano4S54xXf01dRFIVhOQQdRJttp
	mFbDAjZ6wYvm7r9aUhndQvqEQxaOSyipWOREX6NybVLhXqyJ7Q9Gh17OQhl/smdWnSK8Xr8Ce8q
	mVmaaJ/hIUr7F67U1CVsC1FEXGtvx0Ofig9KWzg6T0HEyV87ZsBkzGdEDw09nCeDJEquK0VuiNf
	a0n6GG9Q8drAmKsymLYGuNi3wqlrw/Q0dmk3SSvERzOwvitUlnK2ZGO1fSmtnCup6byRHmD6Vdq
	sFIa5bhqhl7bf33gu4eDDa7nqy7A1
X-Received: by 2002:a05:701a:cb8b:20b0:190:716:4822 with SMTP id a92af1059eb24-1c9ba53f205mr27315188c88.8.1798620124188;
        Wed, 30 Dec 2026 00:42:04 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.41.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:03 -0800 (PST)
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
Subject: [PATCH 0/6] drivers/perf: riscv: Fix PMU counter restarts after overflow and CPU PM
Date: Wed, 30 Dec 2026 16:41:54 +0800
Message-ID: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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

This series fixes how the RISC-V PMU driver decides which counters
to restart after an overflow or a CPU PM transition.

  - A counter can remain allocated while stopped. This happens
    when perf throttles an event.
  - An SBI START request can fail. The event must then remain
    marked as stopped.
  - An overflow callback can change which counters are running.
    perf can throttle a whole group, and KVM can restart a counter.
  - CPU PM should restart only the events it stopped on entry.

Routine perf stat and perf record runs can easily miss these
combinations. We ran into them while working on RISC-V PMU overflow
delivery through Supervisor Software Events (SSE). They also affect
ordinary IRQ delivery.

This series applies on top of Atish Patra's v2 counter delegation
fixes [1] on riscv/for-next at 5789f030ad97. Patches 3 and 6 build
on the changes to overflow handling and CPU PM in that series.

Patch 1 is liutong's fix for the counter base passed to SBI when
restoring a snapshot [2]. Patch 2 restores the stopped state if an
individual SBI START fails, so later reads use the saved count.

Suppose two events in the same group, A and B, overflow together.
When the handler finishes processing A, A is due for a reload.
Processing B can then throttle the whole group, including A.
Patch 3 extends my earlier throttling fix [3] to check event state
after all callbacks have run. Patch 4 skips counters that KVM has
already restarted.

An event can be scheduled out while its overflow IRQ is pending.
By the time the handler finds the overflow mask empty, it has
already paused the other counters. Patch 5 resumes them from their
current values. This preserves the counts even if KVM stopped the
counters but failed to write the snapshot to guest memory.

Atish's series restores the configuration of all delegated events
on resume. Patch 6 limits the restart to events that CPU PM stopped
on entry. Throttled events retain their configuration for perf to
restart them later.

[1] https://lore.kernel.org/r/20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com
[2] https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
[3] https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com

Zhanpeng Zhang (5):
  drivers/perf: riscv: Restore event state on SBI START failure
  drivers/perf: riscv: Keep throttled events stopped after overflow
  drivers/perf: riscv: Track counters rearmed by overflow callbacks
  drivers/perf: riscv: Resume counters on an empty overflow interrupt
  drivers/perf: riscv: Restart only counters stopped for CPU PM

liutong (1):
  perf: riscv: Fix counter_idx_base in PMU snapshot restart

 drivers/perf/riscv_pmu_sbi.c | 156 ++++++++++++++++++++++-------------
 1 file changed, 100 insertions(+), 56 deletions(-)


base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
prerequisite-patch-id: 204b27315907f20b7380e5114406663192939df0
prerequisite-patch-id: 137c0d6208e22ce0edb7d613e99ab54b5c54a14c
prerequisite-patch-id: 27bdac83efaabbee0fc856ad6cc1457acd5ab903
prerequisite-patch-id: a2b4c648d13ec9ff8208ec0abb66286456e91852
prerequisite-patch-id: 002ee57a7f276b240d7f00f2ccd86365e10a4eec
prerequisite-patch-id: 7c863ef7eb6a5f453a978b8eb72bccfbb0004ee7
prerequisite-patch-id: e65c1846e277f31ac06ea99917b0f028c85d6807
prerequisite-patch-id: 450c9714708f8e12bcff85f12f501f3d9b259f15
