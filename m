Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917149;
	b=udsiCHR8lu/PL85G4oi1j786iMC5iBzABUlERtOVAPjYgnJFGxZyDJ1qmta+qihK5Nk6
	 KlzOqQ5W+nJdBaQdI+U8I9f2krwNRv9bcbb56J0IlCQvsBhoHhILq8umHKkzzJN76bcPk
	 n8N8d37RRK8PlwIl5nGP5zda7Nxx4p43jEJyH3b6oZKPB5quLAdu6IoGiVF9jbXFGATWj
	 X4IWZgIi/cLaWRniaLM1r3AG31bcsM0J7QoCQ+f4bzKJi5UDNRQdfrxqLJZlKvBxmZ/Et
	 SHQvjrZQP8TVgRBuZyfs6QK3VeVlH9UIQUrKtSijdXCBWAteSVKy0CIwXbnWBhH9r9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=S7eaaNIXXDGXmw4EtqWXJQR/DfrtHS9t+uX1rHh7MKQ=;
	b=5a3zr2P4Fqm/b/RqTrZfUFcpmLfD9jv5nCpWcSDoX49DD99Ei84o+XmxD+JYyNBZpA/p
	 0GzBMQTCuwu1SpcaiKzYb9aSKsZTlIToVIlAG6UgXHaRX326o6qrkG89zVSRTw68nXVxU
	 /at5Gt3MhnDl5DL/1Ntwh8onnYlOP3GaEnfSnpdOl6RI6QwlEBPuCY/0A5bBVjLLPXyY8
	 Ejfjpem4cuCdmwqDj3KWEZZzER8n0QyKrc4gkJw36sflk1gs2IYcf72rQhz5i0wC34Ani
	 NXFIvvoDUcgmap+qaT0ctAAqMOvB4UlCaNA3LBYXTkv9u/A4WOGrWZXzemxtj8e+t6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fh98IdTl;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CA460A5BC4
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CA460A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fh98IdTl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1723566f8f.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917146; x=1797521946; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7eaaNIXXDGXmw4EtqWXJQR/DfrtHS9t+uX1rHh7MKQ=;
        b=Fh98IdTlfcTK3EBijEJ06rHrki/p8o22Id1QxdyvUJQqWQamsH/A381mOvehG4IFdx
         /1VkUVQ5Fecuc0XwdlmdugJPCp5eiUMmeahG1aialf1Y9kExzqRaihjxvJbMUB7qpGII
         Uic3YHBYWNZWyxuG261U284wkscKQK9T/PMUEFRXBdUB89cyAh1oyM8yYRlv4R+fkPtU
         wcYCwu9l0a8sBJBpKXZ0WiPvRZa3Mi+dkabLQsfiC1ROs9g0YEPbfWhpg3hm98u6Nd8g
         7A3kvss6+h4y5KVD/UVUa39cU7+tw1TqIiQ/i8gHx0Ir2zhKMryCbUAhTezAW6YQ4i5L
         JUyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917146; x=1797521946;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7eaaNIXXDGXmw4EtqWXJQR/DfrtHS9t+uX1rHh7MKQ=;
        b=mKj0bChzLxbLohvNHO3GZfgP6NqQWs1N1awe5sBSvhy+AkfKnfZOzaALiSquiMjMcm
         p4J/l7QTxK+2EdIBMKbXp+N0g6/eSxdyImkZ+Oi/Q/AFAkaRsL9HP3YYf2ncDvcimRpz
         tnV5WjurxDsu7PnXJtz5avVwLhv5jsy4QXIXYbKq6pcysElO9sG9Juk1w1d5AOlQpl3V
         EZopIuTHdjxlR0siEFuzGmXU7A5kyUs4yRPqQ/7lWmdGx+65Yp4RNUhzteIaCiv9xwFp
         cRhGKdZERD/hMe4lAvMmXk2e1KkYZOZ6qL7vcjZfuVGV4Ie1qIK+TEKue9LQ5El/jFi8
         Wdjw==
X-Gm-Message-State: AB4q+uFsBpZRdlW47f923t6VTKbROasSsOdm60yUbMQC8nhdbG77yIgx
	1822/pdVJEiTdI7nglkak5whts+dvw0x6JcAVlrjeRmDBK6BaqFaHKpkd+jCr3MN21U=
X-Gm-Gg: AZFdTZenrVd/VJfsX0w9ly0YkfvYVuFEF/sie6+5kwv1C+9pA58rC8owYUNMb8V6DEH
	bkY5IFltvtlnfs06wok2QJ8qrc8sg/uXnQp3U+dD+ohFOcWE1ivjDENkVdqCdzI6Vxfh1GvXbPR
	26HUHgGUNfawfb8U5NG897YX3hwnnFreyppgKjJ/1WA7o6ZjVDRDzqKf3BnbgvaUztfzGhwA3u3
	eq6Tr5Bn/caYRCpHDFu0uTalCaQiK3NR+ykqIM3OVH3dPzX0h3bldH1iQKc2xtvhaomL2NDoKI2
	vpL2t2UIUKtktAA00peb8/3w+ieN4XAfjTS81U4xzqsRRezYQFkTjFflSro6hP4/wGf4UjnBlV7
	7Fkag+W9ztw5McvOdzFBEp5LFDYomu5LZGFMaLFJV3pXkQ+f1haggbtprnkaINxj14yR374Xkun
	IyGqJaUnyL36VXxexPkbgmmJNLsQBJ9vhnCJmhVWYB6LvYKPiL8FHfgi4zqMpc8pReIbED7c/jg
	cTUt1Cd8zA+Br3JKLY27CqZSq2hl5LgDQDVVQrvlD6NaiD7dPxyq6RoaaBys67rS1Or/ym1rql8
	8sSOyo1DxxY66wxTn2RV0SJOAtBDznUz
X-Received: by 2002:a05:6000:290c:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4e04aa15cafmr10440463f8f.43.1796917143191;
        Thu, 10 Dec 2026 07:39:03 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:39:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:42 +0000
Subject: [PATCH 13/13] perf vendor events arm64: Add C2-Ultra events and
 metrics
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
Message-Id: <20261210-james-perf-c1-events-v1-13-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
In-Reply-To: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
To: Leo Yan <leo.yan@arm.com>, John Garry <john.garry@linux.dev>, 
 Mike Leach <mike.leach@arm.com>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Using the scripts at:
https://gitlab.arm.com/telemetry-solution/telemetry-solution/

Generate perf json for c2-ultra using the following command:
```
$ telemetry-solution/tools/perf_json_generator/generate.py \
  tools/perf/ --telemetry-files \
  telemetry-solution/data/pmu/cpu/specifications/css_mobile_2/arm_c2_ultra_r0p0_pmu.json
```

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../pmu-events/arch/arm64/arm/c2-ultra/bus.json    |   34 +
 .../arch/arm64/arm/c2-ultra/coherency.json         |   14 +
 .../arch/arm64/arm/c2-ultra/cpu_debug.json         |   44 +
 .../arch/arm64/arm/c2-ultra/exception.json         |   62 ++
 .../arch/arm64/arm/c2-ultra/fp_operation.json      |   22 +
 .../arch/arm64/arm/c2-ultra/general.json           |  116 +++
 .../arch/arm64/arm/c2-ultra/l1d_cache.json         |  102 ++
 .../arch/arm64/arm/c2-ultra/l1i_cache.json         |   62 ++
 .../arch/arm64/arm/c2-ultra/l2_cache.json          |  146 +++
 .../arch/arm64/arm/c2-ultra/l3_cache.json          |   42 +
 .../arch/arm64/arm/c2-ultra/ll_cache.json          |   18 +
 .../pmu-events/arch/arm64/arm/c2-ultra/memory.json |   64 ++
 .../arch/arm64/arm/c2-ultra/metrics.json           | 1003 ++++++++++++++++++++
 .../arch/arm64/arm/c2-ultra/retired.json           |  142 +++
 .../pmu-events/arch/arm64/arm/c2-ultra/spe.json    |   42 +
 .../arch/arm64/arm/c2-ultra/spec_operation.json    |  216 +++++
 .../pmu-events/arch/arm64/arm/c2-ultra/stall.json  |  224 +++++
 .../pmu-events/arch/arm64/arm/c2-ultra/sve.json    |   84 ++
 .../arch/arm64/arm/c2-ultra/system_debug.json      |  146 +++
 .../pmu-events/arch/arm64/arm/c2-ultra/tlb.json    |  160 ++++
 .../pmu-events/arch/arm64/arm/c2-ultra/trace.json  |   38 +
 tools/perf/pmu-events/arch/arm64/mapfile.csv       |    1 +
 22 files changed, 2782 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/bus.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/bus.json
new file mode 100644
index 000000000000..de5e3910dc07
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/bus.json
@@ -0,0 +1,34 @@
+[
+    {
+        "ArchStdEvent": "BUS_ACCESS",
+        "PublicDescription": "Counts memory transactions issued by the CPU to the external bus, including snoop requests and snoop responses. Each beat of data is counted individually."
+    },
+    {
+        "ArchStdEvent": "BUS_CYCLES",
+        "PublicDescription": "Counts bus cycles in the CPU. Bus cycles represent a clock cycle in which a transaction could be sent or received on the interface from the CPU to the external bus. Since that interface is driven at the same clock speed as the CPU, this event is a duplicate of CPU_CYCLES."
+    },
+    {
+        "ArchStdEvent": "BUS_ACCESS_RD",
+        "PublicDescription": "Counts memory read transactions seen on the external bus. Each beat of data is counted individually."
+    },
+    {
+        "ArchStdEvent": "BUS_ACCESS_WR",
+        "PublicDescription": "Counts memory write transactions seen on the external bus. Each beat of data is counted individually."
+    },
+    {
+        "ArchStdEvent": "BUS_REQ_RD_PERCYC",
+        "PublicDescription": "Counts memory read transaction requests issued by the CPU to the external bus in progress on a processor cycle."
+    },
+    {
+        "ArchStdEvent": "BUS_REQ_RD",
+        "PublicDescription": "Counts memory read transaction requests issued by the CPU to the external bus."
+    },
+    {
+        "ArchStdEvent": "BUS_REQ_WR",
+        "PublicDescription": "Counts memory write transaction requests issued by the CPU to the external bus."
+    },
+    {
+        "ArchStdEvent": "BUS_REQ",
+        "PublicDescription": "Counts memory transaction requests issued by the CPU to the external bus."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/coherency.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/coherency.json
new file mode 100644
index 000000000000..4f141e16aa99
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/coherency.json
@@ -0,0 +1,14 @@
+[
+    {
+        "ArchStdEvent": "ISNP_HIT_RD",
+        "PublicDescription": "Counts each instruction access that is satisfied by a snoop request that hits in a cache outside of the cache hierarchy of this PE"
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_HWPRF",
+        "PublicDescription": "Counts each data hardware prefetch that is satisfied by a snoop request that hits in a cache outside of the cache hierarchy of this PE."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT",
+        "PublicDescription": "Counts each data access that is satisfied by a snoop request that hits in a cache outside of the cache hierarchy of this PE."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/cpu_debug.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/cpu_debug.json
new file mode 100644
index 000000000000..8f80f8b482b1
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/cpu_debug.json
@@ -0,0 +1,44 @@
+[
+    {
+        "PublicDescription": "Counts the number of pipeline flushes in the commit unit. These flushes refer to architectural and microarchitectural\nflushes that are resolved when an instruction is no longer speculative. It also includes speculative branch redirects\nfor mispredicted branches. These redirects are not necessarily full pipeline flushes, and they may occur before the\nbranch is the oldest instruction in flight.",
+        "EventCode": "0x120",
+        "EventName": "IMP_CT_FLUSH",
+        "BriefDescription": "Pipeline flushes in the commit unit"
+    },
+    {
+        "PublicDescription": "Counts the number of non-speculative pipeline flushes in the commit unit caused by memory hazards, including Read-After-Write,\nWrite-After- Read, and Write-After-Write hazards.",
+        "EventCode": "0x121",
+        "EventName": "IMP_CT_FLUSH_MEM_HAZARD",
+        "BriefDescription": "Non-speculative pipeline flushes in the commit unit due to memory hazards"
+    },
+    {
+        "PublicDescription": "Counts the number of pipeline flushes in the commit unit caused by a non-branch instruction predicted as a branch.\nThis type of flush occurs when the branch predictor incorrectly identifies a regular instruction as a branch,\nwhich causes speculative execution to follow an incorrect control flow path. When the CPU later detects this\nmisprediction, it must flush the pipeline and restart execution from the correct instruction.Counts flushes due\nto non-branch instructions predicted as a branch.",
+        "EventCode": "0x122",
+        "EventName": "IMP_CT_FLUSH_BAD_BRANCH",
+        "BriefDescription": "Pipeline flushes in the commit unit due to non-branch instructions predicted as branch"
+    },
+    {
+        "PublicDescription": "Counts the number of pipeline flushes in the commit unit caused by an Instruction Synchronization Barrier (ISB) or an instruction\nthat causes similar side effects. An ISB is a barrier instruction used to ensure that all previous instructions have completed before\nany subsequent instructions are fetched and executed. It is commonly used when switching execution contexts, modifying system registers,\nor updating the instruction-related state, for example, after self-modifying code. ISBs are necessary for correctness. However, they\nintroduce pipeline stalls, because they force instruction fetch and decode stages to restart.",
+        "EventCode": "0x124",
+        "EventName": "IMP_CT_FLUSH_ISB",
+        "BriefDescription": "Pipeline flushes in the commit unit due to Instruction Synchronization Barrier or similar"
+    },
+    {
+        "PublicDescription": "Counts the number of pipeline flushes in the commit unit that are caused by rare instruction sequences or microarchitecture states.",
+        "EventCode": "0x125",
+        "EventName": "IMP_CT_FLUSH_OTHER",
+        "BriefDescription": "Pipeline flushes in the commit unit due to other hazards"
+    },
+    {
+        "PublicDescription": "Counts any load store detected hazards that are generated due to a Read-After-Read (RAR) ordering hazard. This hazard occurs when a load\noperation is incorrectly speculated or executed out-of-order relative to an earlier load. It leads to potential data inconsistencies. To\nmaintain memory ordering correctness, the CPU invalidates the speculatively executed load instructions and reissues them in the correct order.\nIt flushes the pipeline and execution stalls.",
+        "EventCode": "0x127",
+        "EventName": "IMP_LS_RAR_HAZARD",
+        "BriefDescription": "Generated load store hazards due to a Read-After-Read ordering hazard"
+    },
+    {
+        "PublicDescription": "Counts any load store detected hazards that are generated due to a Read-After-Write (RAW) ordering hazard. This hazard occurs when a younger\nload instruction executes before an older store to the same memory location. It leads to incorrect data being read. The CPU detects such violations\nand triggers a load store flush. It clears the pipeline and re-executes affected instructions to ensure a correct execution order.",
+        "EventCode": "0x128",
+        "EventName": "IMP_LS_RAW_HAZARD",
+        "BriefDescription": "Generated load store hazards due to a Read-After-Write ordering hazard"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/exception.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/exception.json
new file mode 100644
index 000000000000..7126fbf292e0
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/exception.json
@@ -0,0 +1,62 @@
+[
+    {
+        "ArchStdEvent": "EXC_TAKEN",
+        "PublicDescription": "Counts any taken architecturally visible exceptions such as IRQ, FIQ, SError, and other synchronous exceptions. Exceptions are counted whether or not they are taken locally."
+    },
+    {
+        "ArchStdEvent": "EXC_RETURN",
+        "PublicDescription": "Counts any architecturally executed exception return instructions. For example: AArch64: ERET"
+    },
+    {
+        "ArchStdEvent": "EXC_UNDEF",
+        "PublicDescription": "Counts the number of synchronous exceptions which are taken locally that are due to attempting to execute an instruction that is UNDEFINED. Attempting to execute instruction bit patterns that have not been allocated. Attempting to execute instructions when they are disabled. Attempting to execute instructions at an inappropriate Exception level. Attempting to execute an instruction when the value of PSTATE.IL is 1."
+    },
+    {
+        "ArchStdEvent": "EXC_SVC",
+        "PublicDescription": "Counts SVC exceptions taken locally."
+    },
+    {
+        "ArchStdEvent": "EXC_PABORT",
+        "PublicDescription": "Counts synchronous exceptions that are taken locally and caused by Instruction Aborts."
+    },
+    {
+        "ArchStdEvent": "EXC_DABORT",
+        "PublicDescription": "Counts exceptions that are taken locally and are caused by data aborts or SErrors. Conditions that could cause those exceptions are attempting to read or write memory where the MMU generates a fault, attempting to read or write memory with a misaligned address, interrupts from the nSEI inputs and internally generated SErrors."
+    },
+    {
+        "ArchStdEvent": "EXC_IRQ",
+        "PublicDescription": "Counts IRQ exceptions including the virtual IRQs that are taken locally."
+    },
+    {
+        "ArchStdEvent": "EXC_FIQ",
+        "PublicDescription": "Counts FIQ exceptions including the virtual FIQs that are taken locally."
+    },
+    {
+        "ArchStdEvent": "EXC_SMC",
+        "PublicDescription": "Counts SMC exceptions take to EL3."
+    },
+    {
+        "ArchStdEvent": "EXC_HVC",
+        "PublicDescription": "Counts HVC exceptions taken to EL2."
+    },
+    {
+        "ArchStdEvent": "EXC_TRAP_PABORT",
+        "PublicDescription": "Counts exceptions which are traps not taken locally and are caused by Instruction Aborts. For example, attempting to execute an instruction with a misaligned PC."
+    },
+    {
+        "ArchStdEvent": "EXC_TRAP_DABORT",
+        "PublicDescription": "Counts exceptions which are traps not taken locally and are caused by Data Aborts or SError interrupts. Conditions that could cause those exceptions are:\n\n1. Attempting to read or write memory where the MMU generates a fault,\n2. Attempting to read or write memory with a misaligned address,\n3. Interrupts from the SEI input.\n4. internally generated SErrors."
+    },
+    {
+        "ArchStdEvent": "EXC_TRAP_OTHER",
+        "PublicDescription": "Counts the number of synchronous trap exceptions which are not taken locally and are not SVC, SMC, HVC, data aborts, Instruction Aborts, or interrupts."
+    },
+    {
+        "ArchStdEvent": "EXC_TRAP_IRQ",
+        "PublicDescription": "Counts IRQ exceptions including the virtual IRQs that are not taken locally."
+    },
+    {
+        "ArchStdEvent": "EXC_TRAP_FIQ",
+        "PublicDescription": "Counts FIQs which are not taken locally but taken from EL0, EL1,\n or EL2 to EL3 (which would be the normal behavior for FIQs when not executing\n in EL3)."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/fp_operation.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/fp_operation.json
new file mode 100644
index 000000000000..cec3435ac766
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/fp_operation.json
@@ -0,0 +1,22 @@
+[
+    {
+        "ArchStdEvent": "FP_HP_SPEC",
+        "PublicDescription": "Counts speculatively executed half precision floating point operations."
+    },
+    {
+        "ArchStdEvent": "FP_SP_SPEC",
+        "PublicDescription": "Counts speculatively executed single precision floating point operations."
+    },
+    {
+        "ArchStdEvent": "FP_DP_SPEC",
+        "PublicDescription": "Counts speculatively executed double precision floating point operations."
+    },
+    {
+        "ArchStdEvent": "FP_SCALE_OPS_SPEC",
+        "PublicDescription": "Counts speculatively executed scalable single precision floating point operations."
+    },
+    {
+        "ArchStdEvent": "FP_FIXED_OPS_SPEC",
+        "PublicDescription": "Counts speculatively executed non-scalable single precision floating point operations."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/general.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/general.json
new file mode 100644
index 000000000000..2c7f8c50b9f3
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/general.json
@@ -0,0 +1,116 @@
+[
+    {
+        "ArchStdEvent": "CPU_CYCLES",
+        "PublicDescription": "Counts CPU clock cycles (not timer cycles). The clock measured by this event is defined as the physical clock driving the CPU logic."
+    },
+    {
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 0. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 0 arrive at the same time this event increments only once.",
+        "EventCode": "0x198",
+        "EventName": "IMP_L2_CHI_RX_CBUSY_0",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 0"
+    },
+    {
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 1. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 1 arrive at the same time this event increments only once.",
+        "EventCode": "0x199",
+        "EventName": "IMP_L2_CHI_RX_CBUSY_1",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 1"
+    },
+    {
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 2. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 2 arrive at the same time this event increments only once.",
+        "EventCode": "0x19A",
+        "EventName": "IMP_L2_CHI_RX_CBUSY_2",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 2"
+    },
+    {
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 3. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 3 arrive at the same time this event increments only once.",
+        "EventCode": "0x19B",
+        "EventName": "IMP_L2_CHI_RX_CBUSY_3",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 3"
+    },
+    {
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with CBusy multi-threaded set. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy multi-threaded set arrive at the same time this event increments only once.",
+        "EventCode": "0x19C",
+        "EventName": "IMP_L2_CHI_RX_CBUSY_MT",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy multi-threaded set"
+    },
+    {
+        "PublicDescription": "Counts cycles in WFx wait state awake handling external snoop traffic.",
+        "EventCode": "0x225",
+        "EventName": "IMP_WFX_CLOCK_CYCLES",
+        "BriefDescription": "Cycles in WFx awake handling snoop"
+    },
+    {
+        "PublicDescription": "This event counts each resolution from the branch execution pipelines.",
+        "EventCode": "0x3000",
+        "EventName": "IMP_OP_BRU_ISSUE",
+        "BriefDescription": "Branch operation issued"
+    },
+    {
+        "PublicDescription": "This event counts each resolution from the integer execution pipelines.",
+        "EventCode": "0x3001",
+        "EventName": "IMP_OP_DPU_ISSUE",
+        "BriefDescription": "Integer operation issued"
+    },
+    {
+        "PublicDescription": "This event counts each resolution from the vector execution pipelines.",
+        "EventCode": "0x3002",
+        "EventName": "IMP_OP_VPU_ISSUE",
+        "BriefDescription": "Vector/float operation issued"
+    },
+    {
+        "PublicDescription": "This event counts each resolution from the load store execution pipelines.",
+        "EventCode": "0x3003",
+        "EventName": "IMP_OP_LSU_ISSUE",
+        "BriefDescription": "Load/store operation issued"
+    },
+    {
+        "PublicDescription": "This event counts each resolution for store data operations.",
+        "EventCode": "0x3004",
+        "EventName": "IMP_OP_STD_ISSUE",
+        "BriefDescription": "Store data operation issued"
+    },
+    {
+        "PublicDescription": "The counter counts each cycle counted by CPU_CYCLES when PSTATE.SM was enabled.",
+        "EventCode": "0x3212",
+        "EventName": "SM_ACTIVE_CYCLES",
+        "BriefDescription": "Cycles PSTATE.SM enabled"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by CPU_CYCLES where the CPU had a granted\narbitration to the CME unit, such that the SME and Streaming SVE state of the CPU is held in that CME unit.\nIt does not count cycles during which a CPU has requested arbitration and is waiting for\nacknowledgement.",
+        "EventCode": "0x3213",
+        "EventName": "CYCLES_CME_ALLOC",
+        "BriefDescription": "Cycles CME unit allocated"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by CPU_CYCLES where the CPU is in waiting for arbitration\nwhile attempting to access the CME unit. It can be due to an initial arbitration request or contention.",
+        "EventCode": "0x3214",
+        "EventName": "CYCLES_ARB_PENDING_CME",
+        "BriefDescription": "Cycles CME unit arbitration pending"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by CYCLES_ARB_PENDING_CME where the CPU is in waiting for\narbitration due to contention, when it was previously arbitrated to a CME unit but arbitration was\ngranted to another CPU.",
+        "EventCode": "0x3215",
+        "EventName": "CYCLES_CME_RECONNECT_PENDING",
+        "BriefDescription": "Cycles CME unit reconnect pending"
+    },
+    {
+        "PublicDescription": "The counter counts the number of times an arbitration to CME unit is requested, either an initial\nrequest, or a reconnect request due to contention.",
+        "EventCode": "0x3216",
+        "EventName": "ARB_CME_COUNT",
+        "BriefDescription": "CME unit arbitration requests"
+    },
+    {
+        "PublicDescription": "The counter counts the number of times the CPU needs to request arbitration following a\ndisconnect due to contention.",
+        "EventCode": "0x3217",
+        "EventName": "RECONNECT_CME_COUNT",
+        "BriefDescription": "CME unit reconnect requests"
+    },
+    {
+        "ArchStdEvent": "CNT_CYCLES",
+        "PublicDescription": "Increments at a constant frequency equal to the rate of increment of the System Counter, CNTPCT_EL0."
+    },
+    {
+        "ArchStdEvent": "ZA_ACTIVE",
+        "PublicDescription": "The counter counts each cycle counted by CPU_CYCLES when PSTATE.ZA was enabled."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l1d_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l1d_cache.json
new file mode 100644
index 000000000000..17d123376e4b
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l1d_cache.json
@@ -0,0 +1,102 @@
+[
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL",
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line. Since the caches are write-back only for this processor, there are no write-through cache accesses."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE",
+        "PublicDescription": "Counts level 1 data cache accesses from any load/store operations. Atomic operations that resolve in the CPUs caches (near atomic operations) counts as both a write access and read access. Each access to a cache line is counted including the multiple accesses caused by single instructions such as LDM or STM. Each access to other level 1 data or unified memory structures, for example refill buffers, write buffers, and write-back buffers, are also counted."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WB",
+        "PublicDescription": "Counts write-backs of dirty data from the L1 data cache to the L2 cache. This occurs when either a dirty cache line is evicted from L1 data cache and allocated in the L2 cache or dirty data is written to the L2 and possibly to the next level of cache. This event counts both victim cache line evictions and cache write-backs from snoops or cache maintenance operations. The following cache operations are not counted:\n\n1. Invalidations which do not result in data being transferred out of the L1 (such as evictions of clean data),\n2. Full line writes which write to L2 without writing L1, such as write streaming mode. This event is the sum of the L1D_CACHE_WB_CLEAN and L1D_CACHE_WB_VICTIM events."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_LMISS_RD",
+        "PublicDescription": "Counts cache line refills into the level 1 data cache from any memory read operations, that incurred additional latency. Counts same as L1D_CACHE_REFILL_RD on this CPU."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_RD",
+        "PublicDescription": "Counts level 1 data cache accesses from any load operation. Atomic load operations that resolve in the CPUs caches counts as both a write access and read access."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WR",
+        "PublicDescription": "Counts level 1 data cache accesses generated by store operations. This event also counts accesses caused by a DC ZVA (data cache zero, specified by virtual address) instruction. Near atomic operations that resolve in the CPUs caches count as a write access and read access. This event is a subset of the L1D_CACHE event, except this event only counts memory-write operations."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_RD",
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load instructions where the memory read operation misses in the level 1 data cache. This event only counts one event per cache line. This event is a subset of the L1D_CACHE_REFILL event, but only counts memory read operations.\nThis event does not count reads caused by cache maintenance operations or preload instructions."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_WR",
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed store instructions where the memory write operation misses in the level 1 data cache. This event only counts one event per cache line. This event is a subset of the L1D_CACHE_REFILL event, but only counts memory write operations."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_INNER",
+        "PublicDescription": "Counts level 1 data cache refills where the cache line data came from caches inside the immediate cluster of the core."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_OUTER",
+        "PublicDescription": "Counts level 1 data cache refills for which the cache line data came from outside the immediate cluster of the core, like an SLC in the system interconnect or DRAM."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WB_VICTIM",
+        "PublicDescription": "Counts dirty cache line evictions from the level 1 data cache caused by a new cache line allocation. This event does not count evictions caused by cache maintenance operations. This event is a subset of the L1D_CACHE_WB event, but the event only counts write-backs that are a result\nof the line being allocated for an access made by the CPU."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WB_CLEAN",
+        "PublicDescription": "Counts write-backs from the level 1 data cache that are a result of a coherency operation made by another CPU. Event count includes cache maintenance operations. This event is a subset of the L1D_CACHE_WB event."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_INVAL",
+        "PublicDescription": "Counts each explicit invalidation of a cache line in the level 1 data cache caused by:\n\n- Cache Maintenance Operations (CMO) that operate by a virtual address.\n- Broadcast cache coherency operations from another CPU in the system.\n\nThis event does not count for the following conditions:\n\n1. A cache refill invalidates a cache line.\n2. A CMO which is executed on that CPU and invalidates a cache line specified by set/way.\n\nNote that CMOs that operate by set/way cannot be broadcast from one CPU to another."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_RW",
+        "PublicDescription": "Counts level 1 data demand cache accesses from any load or store operation. Near atomic operations that resolve in the CPUs caches counts as both a write access and read access. This event is implemented as L1D_CACHE_RD + L1D_CACHE_WR"
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_PRFM",
+        "PublicDescription": "Counts level 1 data cache accesses from software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_MISS",
+        "PublicDescription": "Counts cache line misses in the level 1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts level 1 data cache refills where the cache line access was generated by software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HWPRF",
+        "PublicDescription": "Counts level 1 data cache accesses from any load/store operations generated by the hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_HWPRF",
+        "PublicDescription": "Counts level 1 data cache refills where the cache line is requested by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HIT_RW_FHWPRF",
+        "PublicDescription": "Counts first level 1 data demand cache hit from any load or store operation where the cache line was fetched by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RD",
+        "PublicDescription": "Counts load data accesses that access the level 1 data cache and hit in a line that is in the process of being loaded into the level 1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_WR",
+        "PublicDescription": "Counts store data accesses that access the level 1 data cache and hit in a line that is in the process of being loaded into the level 1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RW",
+        "PublicDescription": "Counts load or store data accesses that access the level 1 data cache and hit in a line that is in the process of being loaded into the level 1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RW_FHWPRF",
+        "PublicDescription": "Counts first load or store data accesses that access the level 1 data cache and hit in a line that is in the process of being loaded into the level 1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_PRF",
+        "PublicDescription": "Counts level 1 data cache accesses from software preload or prefetch instructions or hardware prefetcher."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l1i_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l1i_cache.json
new file mode 100644
index 000000000000..fc511c5d2021
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l1i_cache.json
@@ -0,0 +1,62 @@
+[
+    {
+        "ArchStdEvent": "L1I_CACHE_REFILL",
+        "PublicDescription": "Counts cache line refills in the level 1 instruction cache caused by a missed instruction fetch. Instruction fetches may include accessing multiple instructions, but the single cache line allocation is counted once."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE",
+        "PublicDescription": "Counts instruction fetches which access the level 1 instruction cache. Instruction cache accesses caused by cache maintenance operations are not counted."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_LMISS",
+        "PublicDescription": "Counts cache line refills into the level 1 instruction cache, that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_RD",
+        "PublicDescription": "Counts demand instruction fetches which access the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_PRFM",
+        "PublicDescription": "Counts instruction fetches generated by software preload or prefetch instructions which access the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HWPRF",
+        "PublicDescription": "Counts instruction fetches which access the level 1 instruction cache generated by the hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts cache line refills in the level 1 instruction cache caused by a missed instruction fetch generated by software preload or prefetch instructions. Instruction fetches may include accessing multiple instructions, but the single cache line allocation is counted once."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT_RD",
+        "PublicDescription": "Counts demand instruction fetches that access the level 1 instruction cache and hit in the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT_RD_FPRFM",
+        "PublicDescription": "Counts demand instruction fetches that access the level 1 instruction cache that hit in the L1 instruction cache and the line was requested by a software prefetch."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT_RD_FHWPRF",
+        "PublicDescription": "Counts demand instruction fetches generated by hardware prefetch that access the level 1 instruction cache and hit in the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT",
+        "PublicDescription": "Counts instruction fetches that access the level 1 instruction cache and hit in the level 1 instruction cache. Instruction cache accesses caused by cache maintenance operations are not counted."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT_PRFM",
+        "PublicDescription": "Counts instruction fetches generated by software preload or prefetch instructions that access the level 1 instruction cache and hit in the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_LFB_HIT_RD",
+        "PublicDescription": "Counts demand instruction fetches that access the level 1 instruction cache and hit in a line that is in the process of being loaded into the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_LFB_HIT_RD_FPRFM",
+        "PublicDescription": "Counts demand instruction fetches generated by software prefetch instructions that access the level 1 instruction cache and hit in a line that is in the process of being loaded into the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_LFB_HIT_RD_FHWPRF",
+        "PublicDescription": "Counts demand instruction fetches generated by hardware prefetch that access the level 1 instruction cache and hit in a line that is in the process of being loaded into the level 1 instruction cache."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l2_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l2_cache.json
new file mode 100644
index 000000000000..5ba68c09f97f
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l2_cache.json
@@ -0,0 +1,146 @@
+[
+    {
+        "ArchStdEvent": "L2D_CACHE",
+        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache. This event is the sum of the L2D_CACHE_RD, L2D_CACHE_WR, L2D_CACHE_PRFM, IMP_L2D_CACHE_L1HWPRF, and L2D_CACHE_HWPRF events."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL",
+        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is the sum of L2D_CACHE_REFILL_RD, L2D_CACHE_REFILL_WR, IMP_L2D_CACHE_REFILL_L1HWPRF, L2D_CACHE_REFILL_HWPRF, and L2D_CACHE_REFILL_PRFM."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WB",
+        "PublicDescription": "Counts write-backs of data from the L2 cache to outside the CPU. This includes snoops to the L2 (from other CPUs) which return data even if the snoops cause an invalidation. L2 cache line invalidations which do not write data outside the CPU and snoops which return data from an L1 cache are not counted. Data would not be written outside the cache when invalidating a clean cache line. This event is the sum of the L2D_CACHE_WB_VICTIM and L2D_CACHE_WB_CLEAN events."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_ALLOCATE",
+        "PublicDescription": "Counts level 2 cache line allocates that do not fetch data from outside the level 2 data or unified cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE",
+        "PublicDescription": "Counts accesses to the level 2 cache due to instruction accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level instruction cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_REFILL",
+        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_RD",
+        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE event, but this event only counts memory read operations."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WR",
+        "PublicDescription": "Counts level 2 cache accesses due to memory write operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE event, but this event only counts memory write operations."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_RD",
+        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE_REFILL event. This event does not count L2 refills caused by stashes into L2."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_WR",
+        "PublicDescription": "Counts refills for memory accesses due to memory write operation counted by L2D_CACHE_WR. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event does not count on this CPU"
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WB_VICTIM",
+        "PublicDescription": "Counts evictions from the level 2 cache because of a line being allocated into the L2 cache. This event is a subset of the L2D_CACHE_WB event."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WB_CLEAN",
+        "PublicDescription": "Counts write-backs from the level 2 cache that are a result of either:\n\n1. Cache maintenance operations,\n\n2. Snoop responses or,\n\n3. Direct cache transfers to another CPU due to a forwarding snoop request. This event is a subset of the L2D_CACHE_WB event."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_INVAL",
+        "PublicDescription": "Counts each explicit invalidation of a cache line in the level 2 cache by cache maintenance operations that operate by a virtual address, or by external coherency operations. This event does not count if either:\n\n1. A cache refill invalidates a cache line or,\n2. A Cache Maintenance Operation (CMO), which invalidates a cache line specified by set/way, is executed on that CPU.\n\nCMOs that operate by set/way cannot be broadcast from one CPU to another."
+    },
+    {
+        "PublicDescription": "Counts level 2 cache demand accesses for which prefetch requests were late. This event counts any lookups\nin the L2 cache that occur after a prefetch request was generated by the prefetcher, but before the prefetched\ncache line is allocated into the cache. It indicates that the prefetch was useful but not on time.",
+        "EventCode": "0x10B",
+        "EventName": "IMP_L2_CACHE_PREFETCH_LATE",
+        "BriefDescription": "Late prefetch requests to L2 cache"
+    },
+    {
+        "PublicDescription": "Counts level 2 cache lookups for load store instructions including store, software prefetch and L1 data prefetch that completed with cache hit on a prefetched line in L2 cache.\nThis event counts L2 cache hits due to a data access on a line that was prefetched by hardware. It does not count if the cache line was not accessed by the CPU but instead was\naccessed by a snoop request from another CPU.",
+        "EventCode": "0x179",
+        "EventName": "IMP_L2_CACHE_PREFETCH_USEFUL",
+        "BriefDescription": "L2 cache lookups for lines allocated by prefetch"
+    },
+    {
+        "PublicDescription": "Counts level 2 cache accesses due to level 1 data cache hardware prefetcher.",
+        "EventCode": "0x1B8",
+        "EventName": "IMP_L2D_CACHE_L1HWPRF",
+        "BriefDescription": "L2D cache access due to L1 hardware prefetch"
+    },
+    {
+        "PublicDescription": "Counts level 2 cache refills where the cache line is requested by a level 1 data cache hardware prefetcher.",
+        "EventCode": "0x1B9",
+        "EventName": "IMP_L2D_CACHE_REFILL_L1HWPRF",
+        "BriefDescription": "L2D cache refill due to L1 hardware prefetch"
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_LMISS_RD",
+        "PublicDescription": "Counts cache line refills into the level 2 unified cache from any memory read operations that incurred additional latency. Counts the same as L2D_CACHE_REFILL_RD in this CPU"
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_LMISS",
+        "PublicDescription": "Counts cache line refills into the level 2 unified cache from any instruction read operations that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_RW",
+        "PublicDescription": "Counts level 2 cache demand accesses from any load/store operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is the sum of the L2D_CACHE_RD and L2D_CACHE_WR events."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_RD",
+        "PublicDescription": "Counts level 2 cache accesses that are due to a demand instruction cache access. Counts same as L1I_CACHE_REFILL_RD on this CPU."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_PRFM",
+        "PublicDescription": "Counts level 2 data cache accesses generated by software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_PRFM",
+        "PublicDescription": "Counts level 2 instruction cache accesses generated by software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_MISS",
+        "PublicDescription": "Counts cache line misses in the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses. Counts same as L2D_CACHE_REFILL in this CPU"
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts refills due to accesses generated as a result of software preload or prefetch instructions as counted by L2D_CACHE_PRFM."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts level 2 instruction cache refills generated by software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HWPRF",
+        "PublicDescription": "Counts level 2 data cache accesses generated by L2D hardware prefetchers."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_HWPRF",
+        "PublicDescription": "Counts level 2 data cache refills where the cache line is requested by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_HIT_RD",
+        "PublicDescription": "Counts level 2 cache hits that are due to a demand instruction cache access."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_RW_FHWPRF",
+        "PublicDescription": "Counts first level 2 data demand cache hit from any load or store operation where the cache line was fetched by a hardware prefetcher. For the L2D_CACHE_HIT events, an L2 cache hit is only counted if the operation is satisfied internally by L2 (i.e. no bus request, no snoop to lower level)."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_HIT_PRFM",
+        "PublicDescription": "Counts level 2 instruction cache hits generated by software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_RW",
+        "PublicDescription": "Counts load or store data accesses that access the level 2 data cache and hit in a line that is in the process of being loaded into the level 2 data cache."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_RW_FHWPRF",
+        "PublicDescription": "Counts first load or store data access that accesses the level 2 cache and hit in a line that is in the process of being loaded into the level 2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_PRF",
+        "PublicDescription": "Counts level 2 data cache accesses from software preload or prefetch instructions or hardware prefetcher."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l3_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l3_cache.json
new file mode 100644
index 000000000000..9e30481cd1bc
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/l3_cache.json
@@ -0,0 +1,42 @@
+[
+    {
+        "ArchStdEvent": "L3D_CACHE_ALLOCATE",
+        "PublicDescription": "Counts level 3 cache line allocates that do not fetch data from outside the level 3 data or unified cache. For example, allocates due to streaming stores."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_REFILL",
+        "PublicDescription": "Counts level 3 accesses that receive data from outside the L3 cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE",
+        "PublicDescription": "Counts level 3 cache accesses. Level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_RD",
+        "PublicDescription": "Counts level 3 cache accesses caused by any memory read operation. Level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_LMISS_RD",
+        "PublicDescription": "Counts any cache line refill into the level 3 cache from memory read operations that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_RW",
+        "PublicDescription": "Counts level 3 cache accesses caused by any memory read or write operation. Level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_PRFM",
+        "PublicDescription": "Counts level 3 cache accesses generated by hardware or software prefetches."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_MISS",
+        "PublicDescription": "Counts level 3 cache accesses that missed in the level 3 cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts cacheable reads generated by hardware or software prefetches that receive data from outside the L3 cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_HIT",
+        "PublicDescription": "Counts each access counted by L3D_CACHE that hits in the Level 3 cache. Level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/ll_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/ll_cache.json
new file mode 100644
index 000000000000..ae83b32ba721
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/ll_cache.json
@@ -0,0 +1,18 @@
+[
+    {
+        "ArchStdEvent": "LL_CACHE",
+        "PublicDescription": "Counts transactions that were returned from outside the core cluster. This event counts transactions for external last level cache when the system register CPUECTLR.EXTLLC bit is set. Counts the same as LL_CACHE_RD on this CPU."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_RD",
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources. This event is a superset of the LL_CACHE_MISS_RD event."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_MISS_RD",
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations. This event is a subset of the LL_CACHE_RD event."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_HIT",
+        "PublicDescription": "Counts each access counted by LL_CACHE that hits in the Last level cache. This event counts transactions for external last level cache when the system register CPUECTLR.EXTLLC bit is set."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/memory.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/memory.json
new file mode 100644
index 000000000000..1daf4c8f0ad1
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/memory.json
@@ -0,0 +1,64 @@
+[
+    {
+        "ArchStdEvent": "MEM_ACCESS",
+        "PublicDescription": "Counts memory accesses issued by the CPU load store unit, where those accesses are issued due to load or store operations. This event counts memory accesses no matter whether the data is received from any level of cache hierarchy or external memory. If memory accesses are broken up into smaller transactions than what were specified in the load or store instructions, then the event counts those smaller memory transactions. Memory accesses generated by the following instructions or activity are not counted:  Instruction fetches, Cache maintenance\ninstructions, Translation table walks or prefetches, Memory prefetch operations. This event counts the sum of the MEM_ACCESS_RD and MEM_ACCESS_WR events."
+    },
+    {
+        "ArchStdEvent": "MEMORY_ERROR",
+        "PublicDescription": "Counts any detected correctable or uncorrectable physical memory errors (ECC or parity) in protected CPUs RAMs. On the core, this event counts errors in the caches (including data and tag rams). Any detected memory error (from either a speculative and abandoned access, or an architecturally executed access) is counted. Note that errors are only detected when the actual protected memory is accessed by an operation."
+    },
+    {
+        "ArchStdEvent": "REMOTE_ACCESS",
+        "PublicDescription": "Counts accesses to another chip, which is implemented as a different CMN mesh in the system. If the CHI bus response back to the core indicates that the data source is from another chip (mesh), then the counter is updated. If no data is returned, even if the system snoops another chip/mesh, then the counter is not updated."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_RD",
+        "PublicDescription": "Counts memory accesses issued by the CPU due to load operations. The event counts any memory load access, no matter whether the data is received from any level of cache hierarchy or external memory. The event also counts atomic load operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions. The following instructions are not counted: 1) Instruction fetches, 2) Cache maintenance instructions,\n3) Translation table walks or prefetches, 4) Memory prefetch operations. This event is a subset of the MEM_ACCESS event\nbut the event only counts memory-read operations."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_WR",
+        "PublicDescription": "Counts memory accesses issued by the CPU due to store operations. The event counts any memory store access, no matter whether the data is located in any level of cache or external memory. The event also counts atomic load and store operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions."
+    },
+    {
+        "PublicDescription": "Counts access where the data was sourced from the DRAM.",
+        "EventCode": "0x3008",
+        "EventName": "IMP_DRAM_ACCESS",
+        "BriefDescription": "Count of loads that were completed at DRAM"
+    },
+    {
+        "ArchStdEvent": "LDST_ALIGN_LAT",
+        "PublicDescription": "Counts the number of memory read and write accesses in a cycle that incurred additional latency, due to the alignment of the address and the size of data being accessed, which results in store crossing a single cache line. This event is implemented as the sum of LD_ALIGN_LAT and ST_ALIGN_LAT on this CPU"
+    },
+    {
+        "ArchStdEvent": "LD_ALIGN_LAT",
+        "PublicDescription": "Counts the number of memory read accesses in a cycle that incurred additional latency, due to the alignment of the address and size of data being accessed, which results in load crossing a single cache line."
+    },
+    {
+        "ArchStdEvent": "ST_ALIGN_LAT",
+        "PublicDescription": "Counts the number of memory write access in a cycle that incurred additional latency, due to the alignment of the address and size of data being accessed incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_CHECKED",
+        "PublicDescription": "Counts the number of memory read and write accesses counted by MEM_ACCESS that are tag checked by the Memory Tagging Extension (MTE). This event is implemented as the sum of MEM_ACCESS_CHECKED_RD and MEM_ACCESS_CHECKED_WR"
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_CHECKED_RD",
+        "PublicDescription": "Counts the number of memory read accesses in a cycle that are tag checked by the Memory Tagging Extension (MTE)."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_CHECKED_WR",
+        "PublicDescription": "Counts the number of memory write accesses in a cycle that is tag checked by the Memory Tagging Extension (MTE)."
+    },
+    {
+        "ArchStdEvent": "INST_FETCH_PERCYC",
+        "PublicDescription": "Counts number of instruction fetches outstanding per cycle, which will provide an average latency of instruction fetch."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_RD_PERCYC",
+        "PublicDescription": "Counts the number of outstanding loads or memory read accesses per cycle."
+    },
+    {
+        "ArchStdEvent": "INST_FETCH",
+        "PublicDescription": "Counts Instruction memory accesses that the PE makes."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/metrics.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/metrics.json
new file mode 100644
index 000000000000..48c527416aac
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/metrics.json
@@ -0,0 +1,1003 @@
+[
+    {
+        "ArchStdEvent": "backend_bound"
+    },
+    {
+        "MetricName": "backend_busy_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to issue queues being full to accept operations for execution.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cache_l1d_bound",
+        "MetricExpr": "STALL_BACKEND_L1D / (STALL_BACKEND_L1D + STALL_BACKEND_MEM) * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory access latency issues caused by level 1 data cache misses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cache_l2d_bound",
+        "MetricExpr": "STALL_BACKEND_MEM / (STALL_BACKEND_L1D + STALL_BACKEND_MEM) * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory access latency issues caused by level 2 data cache misses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cme_backpressure_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY_CMEBOUND / STALL_BACKEND_BUSY_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the CME unit is busy\ndue to other reasons.",
+        "MetricGroup": "Topdown_CME",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cme_busy_arb_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY_CME_ARB / STALL_BACKEND_BUSY_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend because a CME unit is busy. The\ninstruction cannot be sent to the CME unit because it is waiting for arbitration.",
+        "MetricGroup": "Topdown_CME",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cme_cpu_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY_CME_CPUBOUND / STALL_BACKEND_BUSY_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the CME unit of the backend due to dependency\nto the other units of CPU for execution.",
+        "MetricGroup": "Topdown_CME",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_core_bound",
+        "MetricExpr": "STALL_BACKEND_CPUBOUND / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to backend core resource constraints not related to instruction fetch latency issues caused by memory access components.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_core_cme_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY_CME / STALL_BACKEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to the resource constraints to dispatch to the CME unit.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_core_other_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_CPUBOUND_OTHER / STALL_BACKEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as some other resource is unavailable.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_core_rename_bound",
+        "MetricExpr": "STALL_BACKEND_RENAME / STALL_BACKEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the rename unit registers are unavailable.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_core_spec_throttle_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_SPEC_THROT / STALL_BACKEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the processor is stalling due to power throttling linked to low confidence branches",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_bound",
+        "MetricExpr": "STALL_BACKEND_MEMBOUND / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to backend core resource constraints related to memory access latency issues caused by memory access components.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cache_bound",
+        "MetricExpr": "(STALL_BACKEND_L1D + STALL_BACKEND_MEM) / STALL_BACKEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory latency issues caused by data cache misses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_barrier_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME_BARRIER / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the CME unit is busy\nbecause a CPU barrier waits for CME load/store transaction completion.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME / STALL_BACKEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend caused by\nload or store address hazards caused by the CME unit memory execution dependency.\nCME unit and PE share the CPU memory subsystem and are synchronized via the LSRT block,\ncausing memory execution units in them to have dependencies on data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_hazard_cpu_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME_HZ_ON_CPU / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend\ndue to a CME LSRT hazard causing CME unit instructions to stall. CME unit and PE share the CPU memory subsystem and are\nsynchronized via the LSRT block, causing both the execution units to have dependencies\non data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_lsrt_full_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME_LSRT_FULL / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the CME unit is busy\ndue to the LSRT being full. CME unit and PE share the CPU memory subsystem and are\nsynchronized via the LSRT block, causing both execution units to have dependencies\non data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cpu_hazard_cme_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CPU_HZ_ON_CME / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the CME unit is busy\ndue to CME LSRT hazard causing CPU instructions to stall. CME unit and PE share the CPU memory subsystem and are\nsynchronized via the LSRT block, causing both execution units to have dependencies\non data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_store_bound",
+        "MetricExpr": "STALL_BACKEND_ST / STALL_BACKEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory write pending caused by stores stalled in the pre-commit stage.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_tlb_bound",
+        "MetricExpr": "STALL_BACKEND_TLB / STALL_BACKEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory access latency issues caused by data TLB misses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_stalled_cycles",
+        "MetricExpr": "STALL_BACKEND / CPU_CYCLES * 100",
+        "BriefDescription": "This metric is the percentage of cycles that were stalled due to resource constraints in the backend unit of the processor.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "ArchStdEvent": "bad_speculation",
+        "MetricExpr": "(1 - STALL_SLOT / (10 * CPU_CYCLES)) * (1 - OP_RETIRED / OP_SPEC) * 100 + STALL_FRONTEND_FLUSH / CPU_CYCLES * 100"
+    },
+    {
+        "MetricName": "barrier_percentage",
+        "MetricExpr": "(ISB_SPEC + DSB_SPEC + DMB_SPEC) / INST_SPEC * 100",
+        "BriefDescription": "This metric measures instruction and data barrier operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "branch_direct_ratio",
+        "MetricExpr": "BR_IMMED_RETIRED / BR_RETIRED",
+        "BriefDescription": "This metric measures the ratio of direct branches retired to the total number of branches architecturally executed.",
+        "MetricGroup": "Branch_Effectiveness",
+        "ScaleUnit": "1per branch"
+    },
+    {
+        "MetricName": "branch_indirect_ratio",
+        "MetricExpr": "BR_IND_RETIRED / BR_RETIRED",
+        "BriefDescription": "This metric measures the ratio of indirect branches retired, including function returns, to the total number of branches architecturally executed.",
+        "MetricGroup": "Branch_Effectiveness",
+        "ScaleUnit": "1per branch"
+    },
+    {
+        "MetricName": "branch_misprediction_ratio",
+        "MetricExpr": "BR_MIS_PRED_RETIRED / BR_RETIRED",
+        "BriefDescription": "This metric measures the ratio of branches mispredicted to the total number of branches architecturally executed. This gives an indication of the effectiveness of the branch prediction unit.",
+        "MetricGroup": "Miss_Ratio;Branch_Effectiveness",
+        "ScaleUnit": "100percent of branches"
+    },
+    {
+        "MetricName": "branch_mpki",
+        "MetricExpr": "BR_MIS_PRED_RETIRED / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of branch mispredictions per thousand instructions executed.",
+        "MetricGroup": "MPKI;Branch_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "branch_percentage",
+        "MetricExpr": "PC_WRITE_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures branch operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "branch_port_utilization",
+        "MetricExpr": "IMP_OP_BRU_ISSUE / CPU_CYCLES",
+        "BriefDescription": "This metric measures the average number of branch operations executed per cycle",
+        "MetricGroup": "Port_Utilization",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "branch_return_ratio",
+        "MetricExpr": "BR_RETURN_RETIRED / BR_RETIRED",
+        "BriefDescription": "This metric measures the ratio of branches retired that are function returns to the total number of branches architecturally executed.",
+        "MetricGroup": "Branch_Effectiveness",
+        "ScaleUnit": "1per branch"
+    },
+    {
+        "MetricName": "bus_access_average_count",
+        "MetricExpr": "(BUS_ACCESS_RD + BUS_ACCESS_WR) / BUS_REQ",
+        "BriefDescription": "This metric measures the average count of bus accesses taken for read and write requests made by this processor",
+        "MetricGroup": "Bus_Effectiveness",
+        "ScaleUnit": "1bus accesses"
+    },
+    {
+        "MetricName": "bus_read_requests_average_latency",
+        "MetricExpr": "BUS_REQ_RD_PERCYC / BUS_REQ_RD",
+        "BriefDescription": "This metric measures the average latency of read requests made by this processor on the system bus in CPU cycles",
+        "MetricGroup": "Average_Latency;Bus_Effectiveness",
+        "ScaleUnit": "1cycles"
+    },
+    {
+        "MetricName": "cas_far_ratio",
+        "MetricExpr": "1 - CAS_NEAR_SPEC / CAS_SPEC",
+        "BriefDescription": "This metric measures the ratio of compare and swap instructions that did not execute locally to the PE to the total compare and swap instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per compare and swap instruction"
+    },
+    {
+        "MetricName": "cas_near_fail_ratio",
+        "MetricExpr": "1 - CAS_NEAR_PASS / CAS_NEAR_SPEC",
+        "BriefDescription": "This metric measures the ratio of failed compare and swap instructions speculatively executed locally to the PE that do not update the location accessed to the total near compare and swap instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per near compare and swap instruction"
+    },
+    {
+        "MetricName": "cas_near_pass_ratio",
+        "MetricExpr": "CAS_NEAR_PASS / CAS_NEAR_SPEC",
+        "BriefDescription": "This metric measures the ratio of passed compare and swap instructions speculatively executed locally to the PE that updated the location accessed to the total near compare and swap instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per near compare and swap instruction"
+    },
+    {
+        "MetricName": "cas_near_ratio",
+        "MetricExpr": "CAS_NEAR_SPEC / CAS_SPEC",
+        "BriefDescription": "This metric measures the ratio of compare and swap instructions speculatively executed locally to the PE to the total compare and swap instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per compare and swap instruction"
+    },
+    {
+        "MetricName": "cme_alloc_cycles_ratio",
+        "MetricExpr": "CYCLES_CME_ALLOC / CPU_CYCLES * 100",
+        "BriefDescription": "This metric measures the ratio of cycles where the CPU had a CME unit allocated to it,\nsuch that the SME and Streaming SVE state of the CPU is held in that CME unit\nto the total number of CPU cycles.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "cme_arb_pending_ratio",
+        "MetricExpr": "CYCLES_ARB_PENDING_CME / CPU_CYCLES * 100",
+        "BriefDescription": "This metric measures the ratio of cycles where the CPU is in arbitration while attempting\nto access a CME unit to the total number of CPU cycles.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "crypto_percentage",
+        "MetricExpr": "CRYPTO_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures crypto operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "dtlb_mpki",
+        "MetricExpr": "DTLB_WALK / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of data TLB Walks per thousand instructions executed.",
+        "MetricGroup": "MPKI;DTLB_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "dtlb_walk_average_depth",
+        "MetricExpr": "DTLB_STEP / DTLB_WALK",
+        "BriefDescription": "This metric measures the average depth of the data TLB walks for a data TLB refill",
+        "MetricGroup": "DTLB_Effectiveness",
+        "ScaleUnit": "1page table accesses"
+    },
+    {
+        "MetricName": "dtlb_walk_average_latency",
+        "MetricExpr": "DTLB_WALK_PERCYC / DTLB_WALK",
+        "BriefDescription": "This metric measures the average latency of data TLB walks in CPU cycles",
+        "MetricGroup": "DTLB_Effectiveness;Average_Latency",
+        "ScaleUnit": "1cycles"
+    },
+    {
+        "MetricName": "dtlb_walk_block_ratio",
+        "MetricExpr": "DTLB_WALK_BLOCK / L1D_TLB",
+        "BriefDescription": "This metric measures the ratio of data TLB Walks that returned a block to the total number of data TLB accesses. Block size is any memory block larger than the page granule size set by the system.",
+        "MetricGroup": "DTLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "dtlb_walk_large_ratio",
+        "MetricExpr": "DTLB_WALK_LARGE / L1D_TLB",
+        "BriefDescription": "This metric measures the ratio of data TLB Walks that returned large page to the total number of data TLB accesses.",
+        "MetricGroup": "DTLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "dtlb_walk_page_ratio",
+        "MetricExpr": "DTLB_WALK_PAGE / L1D_TLB",
+        "BriefDescription": "This metric measures the ratio of data TLB Walks that returned a page to the total number of data TLB accesses. Page size is determined by the page granule size set by the system.",
+        "MetricGroup": "DTLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "dtlb_walk_ratio",
+        "MetricExpr": "DTLB_WALK / L1D_TLB",
+        "BriefDescription": "This metric measures the ratio of data TLB Walks to the total number of data TLB accesses. This gives an indication of the effectiveness of the data TLB accesses.",
+        "MetricGroup": "Miss_Ratio;DTLB_Effectiveness",
+        "ScaleUnit": "100percent of TLB accesses"
+    },
+    {
+        "MetricName": "dtlb_walk_small_ratio",
+        "MetricExpr": "DTLB_WALK_SMALL / L1D_TLB",
+        "BriefDescription": "This metric measures the ratio of data TLB Walks that returned small page to the total number of data TLB accesses.",
+        "MetricGroup": "DTLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "fp16_percentage",
+        "MetricExpr": "FP_HP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures half-precision floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "FP_Precision_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "fp32_percentage",
+        "MetricExpr": "FP_SP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures single-precision floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "FP_Precision_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "fp64_percentage",
+        "MetricExpr": "FP_DP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures double-precision floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "FP_Precision_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "fp_ops_per_cycle",
+        "MetricExpr": "(FP_SCALE_OPS_SPEC + FP_FIXED_OPS_SPEC) / CPU_CYCLES",
+        "BriefDescription": "This metric measures floating point operations per cycle in any precision performed by any instruction. Operations are counted by computation and by vector lanes, fused computations such as multiply-add count as twice per vector lane for example.",
+        "MetricGroup": "FP_Arithmetic_Intensity",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "ArchStdEvent": "frontend_bound",
+        "MetricExpr": "(STALL_SLOT_FRONTEND / (10 * CPU_CYCLES) - STALL_FRONTEND_FLUSH / CPU_CYCLES) * 100"
+    },
+    {
+        "MetricName": "frontend_cache_l1i_bound",
+        "MetricExpr": "STALL_FRONTEND_L1I / (STALL_FRONTEND_L1I + STALL_FRONTEND_MEM) * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to memory access latency issues caused by level 1 instruction cache misses.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_cache_l2i_bound",
+        "MetricExpr": "STALL_FRONTEND_MEM / (STALL_FRONTEND_L1I + STALL_FRONTEND_MEM) * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to memory access latency issues caused by level 2 instruction cache misses.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_core_bound",
+        "MetricExpr": "STALL_FRONTEND_CPUBOUND / STALL_FRONTEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to frontend core resource constraints not related to instruction fetch latency issues caused by memory access components.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_core_flow_bound",
+        "MetricExpr": "STALL_FRONTEND_FLOW / STALL_FRONTEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend as the decode unit is awaiting input from the branch prediction unit.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_core_flush_bound",
+        "MetricExpr": "STALL_FRONTEND_FLUSH / STALL_FRONTEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend as the processor is recovering from a pipeline flush caused by bad speculation or other machine resteers.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_core_flush_machine_clear_bound",
+        "MetricExpr": "IMP_STALL_FRONTEND_FLUSH_CLEAR / STALL_FRONTEND_FLUSH * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend as the processor is recovering from a pipeline flush caused by machine resteers other than bad speculation.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_core_flush_resteer_bound",
+        "MetricExpr": "IMP_STALL_FRONTEND_FLUSH_RESTEER / STALL_FRONTEND_FLUSH * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend as the processor is recovering from a pipeline flush caused by bad speculation.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_core_spec_throttle_bound",
+        "MetricExpr": "IMP_STALL_FRONTEND_SPEC_THROT / STALL_FRONTEND_CPUBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend as the processor is stalling due to power throttling linked to low confidence branches",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_mem_bound",
+        "MetricExpr": "STALL_FRONTEND_MEMBOUND / STALL_FRONTEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to frontend core resource constraints related to the instruction fetch latency issues caused by memory access components.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_mem_cache_bound",
+        "MetricExpr": "(STALL_FRONTEND_L1I + STALL_FRONTEND_MEM) / STALL_FRONTEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to instruction fetch latency issues caused by instruction cache misses.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_mem_tlb_bound",
+        "MetricExpr": "STALL_FRONTEND_TLB / STALL_FRONTEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to instruction fetch latency issues caused by instruction TLB misses.",
+        "MetricGroup": "Topdown_Frontend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "frontend_stalled_cycles",
+        "MetricExpr": "STALL_FRONTEND / CPU_CYCLES * 100",
+        "BriefDescription": "This metric is the percentage of cycles that were stalled due to resource constraints in the frontend unit of the processor.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "instruction_fetch_average_latency",
+        "MetricExpr": "INST_FETCH_PERCYC / INST_FETCH",
+        "BriefDescription": "This metric measures the average latency of instruction fetches in CPU cycles",
+        "MetricGroup": "Average_Latency",
+        "ScaleUnit": "1cycles"
+    },
+    {
+        "MetricName": "int_port_utilization",
+        "MetricExpr": "IMP_OP_DPU_ISSUE / CPU_CYCLES",
+        "BriefDescription": "This metric measures the average number of integer operations executed per cycle",
+        "MetricGroup": "Port_Utilization",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "integer_dp_percentage",
+        "MetricExpr": "DP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures scalar integer operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "ipc",
+        "MetricExpr": "INST_RETIRED / CPU_CYCLES",
+        "BriefDescription": "This metric measures the number of instructions retired per cycle.",
+        "MetricGroup": "General",
+        "ScaleUnit": "1per cycle"
+    },
+    {
+        "MetricName": "iq_stall_lsu_percentage",
+        "MetricExpr": "IMP_STALL_BACKEND_IQ_LS / STALL_BACKEND_BUSY * 100",
+        "BriefDescription": "This metric measures the percentage of backend stall cycles where the load or store operations IQ could not accept new instructions",
+        "MetricGroup": "IQ_Effectiveness",
+        "ScaleUnit": "1percent of backend stalls"
+    },
+    {
+        "MetricName": "iq_stall_mx_percentage",
+        "MetricExpr": "IMP_STALL_BACKEND_IQ_MX / STALL_BACKEND_BUSY * 100",
+        "BriefDescription": "This metric measures the percentage of backend stall cycles where the complex integer operations IQ could not accept new instructions",
+        "MetricGroup": "IQ_Effectiveness",
+        "ScaleUnit": "1percent of backend stalls"
+    },
+    {
+        "MetricName": "iq_stall_sx_percentage",
+        "MetricExpr": "IMP_STALL_BACKEND_IQ_SX / STALL_BACKEND_BUSY * 100",
+        "BriefDescription": "This metric measures the percentage of backend stall cycles where the integer operations IQ could not accept new instructions",
+        "MetricGroup": "IQ_Effectiveness",
+        "ScaleUnit": "1percent of backend stalls"
+    },
+    {
+        "MetricName": "iq_stall_vpu_percentage",
+        "MetricExpr": "IMP_STALL_BACKEND_IQ_VX / STALL_BACKEND_BUSY * 100",
+        "BriefDescription": "This metric measures the percentage of backend stall cycles where the vector operations IQ could not accept new instructions",
+        "MetricGroup": "IQ_Effectiveness",
+        "ScaleUnit": "1percent of backend stalls"
+    },
+    {
+        "MetricName": "itlb_mpki",
+        "MetricExpr": "ITLB_WALK / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of instruction TLB Walks per thousand instructions executed.",
+        "MetricGroup": "MPKI;ITLB_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "itlb_walk_average_depth",
+        "MetricExpr": "ITLB_STEP / ITLB_WALK",
+        "BriefDescription": "This metric measures the average depth of the instruction TLB walks for an instruction TLB refill",
+        "MetricGroup": "ITLB_Effectiveness",
+        "ScaleUnit": "1page accesses"
+    },
+    {
+        "MetricName": "itlb_walk_average_latency",
+        "MetricExpr": "ITLB_WALK_PERCYC / ITLB_WALK",
+        "BriefDescription": "This metric measures the average latency of instruction TLB walks in CPU cycles",
+        "MetricGroup": "ITLB_Effectiveness;Average_Latency",
+        "ScaleUnit": "1cycles"
+    },
+    {
+        "MetricName": "itlb_walk_block_ratio",
+        "MetricExpr": "ITLB_WALK_BLOCK / L1I_TLB",
+        "BriefDescription": "This metric measures the ratio of instruction TLB Walks that returned a block to the total number of instruction TLB accesses. Block size is any memory block larger than the page granule size set by the system.",
+        "MetricGroup": "ITLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "itlb_walk_large_ratio",
+        "MetricExpr": "ITLB_WALK_LARGE / L1I_TLB",
+        "BriefDescription": "This metric measures the ratio of instruction TLB Walks that returned large page to the total number of instruction TLB accesses.",
+        "MetricGroup": "ITLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "itlb_walk_page_ratio",
+        "MetricExpr": "ITLB_WALK_PAGE / L1I_TLB",
+        "BriefDescription": "This metric measures the ratio of instruction TLB Walks that returned a page to the total number of instruction TLB accesses. Page size is determined by the page granule size set by the system.",
+        "MetricGroup": "ITLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "itlb_walk_ratio",
+        "MetricExpr": "ITLB_WALK / L1I_TLB",
+        "BriefDescription": "This metric measures the ratio of instruction TLB Walks to the total number of instruction TLB accesses. This gives an indication of the effectiveness of the instruction TLB accesses.",
+        "MetricGroup": "Miss_Ratio;ITLB_Effectiveness",
+        "ScaleUnit": "100percent of TLB accesses"
+    },
+    {
+        "MetricName": "itlb_walk_small_ratio",
+        "MetricExpr": "ITLB_WALK_SMALL / L1I_TLB",
+        "BriefDescription": "This metric measures the ratio of instruction TLB Walks that returned small page to the total number of instruction TLB accesses.",
+        "MetricGroup": "ITLB_Effectiveness",
+        "ScaleUnit": "1per TLB access"
+    },
+    {
+        "MetricName": "l1_prefetcher_accuracy",
+        "MetricExpr": "(L1D_CACHE_HIT_RW_FHWPRF + L1D_LFB_HIT_RW_FHWPRF) / (L1D_CACHE_REFILL_HWPRF + L1D_LFB_HIT_RW_FHWPRF)",
+        "BriefDescription": "This metric measures L1D cache prefetcher accuracy",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1useful prefetches per total prefetches"
+    },
+    {
+        "MetricName": "l1_prefetcher_coverage",
+        "MetricExpr": "(L1D_CACHE_HIT_RW_FHWPRF + L1D_LFB_HIT_RW_FHWPRF) / (L1D_CACHE_HIT_RW_FHWPRF + L1D_CACHE_REFILL_RD + L1D_CACHE_REFILL_WR)",
+        "BriefDescription": "This metric measures L1D cache prefetcher coverage",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1useful prefetches per demand misses"
+    },
+    {
+        "MetricName": "l1_prefetcher_timeliness",
+        "MetricExpr": "L1D_CACHE_HIT_RW_FHWPRF / (L1D_CACHE_HIT_RW_FHWPRF + L1D_LFB_HIT_RW_FHWPRF)",
+        "BriefDescription": "This metric measures L1D cache prefetcher timeliness",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1timely prefetches per useful prefetches"
+    },
+    {
+        "MetricName": "l1d_cache_demand_mpki",
+        "MetricExpr": "(L1D_CACHE_REFILL_RD + L1D_CACHE_REFILL_WR) / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 1 data cache demand accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;L1D_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l1d_cache_miss_ratio",
+        "MetricExpr": "L1D_CACHE_REFILL / L1D_CACHE",
+        "BriefDescription": "This metric measures the ratio of level 1 data cache accesses missed to the total number of level 1 data cache accesses. This gives an indication of the effectiveness of the level 1 data cache.",
+        "MetricGroup": "Miss_Ratio;L1D_Cache_Effectiveness",
+        "ScaleUnit": "100percent of cache accesses"
+    },
+    {
+        "MetricName": "l1d_cache_mpki",
+        "MetricExpr": "L1D_CACHE_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 1 data cache accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;L1D_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l1d_tlb_miss_ratio",
+        "MetricExpr": "L1D_TLB_REFILL / L1D_TLB",
+        "BriefDescription": "This metric measures the ratio of level 1 data TLB accesses missed to the total number of level 1 data TLB accesses. This gives an indication of the effectiveness of the level 1 data TLB.",
+        "MetricGroup": "Miss_Ratio;DTLB_Effectiveness",
+        "ScaleUnit": "100percent of TLB accesses"
+    },
+    {
+        "MetricName": "l1d_tlb_mpki",
+        "MetricExpr": "L1D_TLB_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 1 data TLB accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;DTLB_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l1i_cache_miss_ratio",
+        "MetricExpr": "L1I_CACHE_REFILL / L1I_CACHE",
+        "BriefDescription": "This metric measures the ratio of level 1 instruction cache accesses missed to the total number of level 1 instruction cache accesses. This gives an indication of the effectiveness of the level 1 instruction cache.",
+        "MetricGroup": "Miss_Ratio;L1I_Cache_Effectiveness",
+        "ScaleUnit": "100percent of cache accesses"
+    },
+    {
+        "MetricName": "l1i_cache_mpki",
+        "MetricExpr": "L1I_CACHE_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 1 instruction cache accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;L1I_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l1i_tlb_miss_ratio",
+        "MetricExpr": "L1I_TLB_REFILL / L1I_TLB",
+        "BriefDescription": "This metric measures the ratio of level 1 instruction TLB accesses missed to the total number of level 1 instruction TLB accesses. This gives an indication of the effectiveness of the level 1 instruction TLB.",
+        "MetricGroup": "Miss_Ratio;ITLB_Effectiveness",
+        "ScaleUnit": "100percent of TLB accesses"
+    },
+    {
+        "MetricName": "l1i_tlb_mpki",
+        "MetricExpr": "L1I_TLB_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 1 instruction TLB accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;ITLB_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l2_prefetcher_accuracy_l1hwprf_exclusive",
+        "MetricExpr": "(L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF) / (L2D_CACHE_REFILL_HWPRF - IMP_L2_CACHE_PREFETCH_USEFUL - IMP_L2_CACHE_PREFETCH_LATE + L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF)",
+        "BriefDescription": "This metric measures L2D cache prefetcher accuracy excluding L1 hardware prefetch requests",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1useful prefetches per total prefetches"
+    },
+    {
+        "MetricName": "l2_prefetcher_accuracy_l1hwprf_inclusive",
+        "MetricExpr": "(IMP_L2_CACHE_PREFETCH_USEFUL + IMP_L2_CACHE_PREFETCH_LATE) / L2D_CACHE_REFILL_HWPRF",
+        "BriefDescription": "This metric measures L2D cache prefetcher accuracy treating L1 hardware prefetches as demand requests",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1useful prefetches per total prefetches"
+    },
+    {
+        "MetricName": "l2_prefetcher_coverage_l1hwprf_exclusive",
+        "MetricExpr": "(L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF) / (L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF + L2D_CACHE_REFILL_RD + L2D_CACHE_REFILL_WR)",
+        "BriefDescription": "This metric measures L2D cache prefetcher coverage excluding L1 hardware prefetch requests",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1useful prefetches per demand misses"
+    },
+    {
+        "MetricName": "l2_prefetcher_coverage_l1hwprf_inclusive",
+        "MetricExpr": "(IMP_L2_CACHE_PREFETCH_USEFUL + IMP_L2_CACHE_PREFETCH_LATE) / (IMP_L2_CACHE_PREFETCH_USEFUL + IMP_L2_CACHE_PREFETCH_LATE + L2D_CACHE_REFILL - L2D_CACHE_REFILL_HWPRF)",
+        "BriefDescription": "This metric measures L2D cache prefetcher coverage treating L1 hardware prefetches as demand requests",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1useful prefetches per demand misses"
+    },
+    {
+        "MetricName": "l2_prefetcher_timeliness_l1hwprf_exclusive",
+        "MetricExpr": "L2D_CACHE_HIT_RW_FHWPRF / (L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF)",
+        "BriefDescription": "This metric measures L2D cache prefetcher timeliness excluding L1 hardware prefetch requests",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1timely prefetches per useful prefetches"
+    },
+    {
+        "MetricName": "l2_prefetcher_timeliness_l1hwprf_inclusive",
+        "MetricExpr": "IMP_L2_CACHE_PREFETCH_USEFUL / (IMP_L2_CACHE_PREFETCH_USEFUL + IMP_L2_CACHE_PREFETCH_LATE)",
+        "BriefDescription": "This metric measures L2D cache prefetcher timeliness treating L1 hardware prefetches as demand requests",
+        "MetricGroup": "Prefetcher_Effectiveness",
+        "ScaleUnit": "1timely prefetches per useful prefetches"
+    },
+    {
+        "MetricName": "l2_tlb_miss_ratio",
+        "MetricExpr": "L2D_TLB_REFILL / L2D_TLB",
+        "BriefDescription": "This metric measures the ratio of level 2 unified TLB accesses missed to the total number of level 2 unified TLB accesses. This gives an indication of the effectiveness of the level 2 TLB.",
+        "MetricGroup": "Miss_Ratio;ITLB_Effectiveness;DTLB_Effectiveness",
+        "ScaleUnit": "100percent of TLB accesses"
+    },
+    {
+        "MetricName": "l2_tlb_mpki",
+        "MetricExpr": "L2D_TLB_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 2 unified TLB accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;ITLB_Effectiveness;DTLB_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l2d_cache_demand_mpki",
+        "MetricExpr": "(L2D_CACHE_REFILL_RD + L2D_CACHE_REFILL_WR) / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 2 unified cache data demand accesses missed per thousand instructions executed. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "MPKI;L2D_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l2d_cache_miss_ratio",
+        "MetricExpr": "L2D_CACHE_REFILL / L2D_CACHE",
+        "BriefDescription": "This metric measures the ratio of level 2 cache data accesses missed to the total number of level 2 data cache accesses. This gives an indication of the effectiveness of data accesses in the level 2 cache, which is a unified cache that stores both data and instruction. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "Miss_Ratio;L2D_Cache_Effectiveness",
+        "ScaleUnit": "1per cache access"
+    },
+    {
+        "MetricName": "l2d_cache_mpki",
+        "MetricExpr": "L2D_CACHE_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 2 unified cache data accesses missed per thousand instructions executed. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "MPKI;L2D_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l2i_cache_miss_ratio",
+        "MetricExpr": "L2I_CACHE_REFILL / L2I_CACHE",
+        "BriefDescription": "This metric measures the ratio of level 2 cache instruction accesses missed to the total number of level 2 cache instruction accesses. This gives an indication of the effectiveness of instruction accesses in the level 2 cache, which is a unified cache that stores both data and instruction. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "Miss_Ratio;L2I_Cache_Effectiveness",
+        "ScaleUnit": "1per cache access"
+    },
+    {
+        "MetricName": "l2i_cache_mpki",
+        "MetricExpr": "L2I_CACHE_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 2 unified cache instruction accesses missed per thousand instructions executed. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "MPKI;L2I_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "l3_cache_miss_ratio",
+        "MetricExpr": "L3D_CACHE_REFILL / L3D_CACHE",
+        "BriefDescription": "This metric measures the ratio of level 3 cache accesses missed to the total number of level 3 cache accesses. This gives an indication of the effectiveness of the level 3 cache, which is a unified cache that stores both data and instruction. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "Miss_Ratio;L3_Cache_Effectiveness",
+        "ScaleUnit": "1per cache access"
+    },
+    {
+        "MetricName": "l3_cache_mpki",
+        "MetricExpr": "L3D_CACHE_REFILL / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of level 3 unified cache accesses missed per thousand instructions executed. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "MPKI;L3_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "ll_cache_read_hit_ratio",
+        "MetricExpr": "(LL_CACHE_RD - LL_CACHE_MISS_RD) / LL_CACHE_RD",
+        "BriefDescription": "This metric measures the ratio of last level cache read accesses hit in the cache to the total number of last level cache accesses. This gives an indication of the effectiveness of the last level cache for read traffic. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a system level cache.",
+        "MetricGroup": "LL_Cache_Effectiveness",
+        "ScaleUnit": "100percent of cache accesses"
+    },
+    {
+        "MetricName": "ll_cache_read_miss_ratio",
+        "MetricExpr": "LL_CACHE_MISS_RD / LL_CACHE_RD",
+        "BriefDescription": "This metric measures the ratio of last level cache read accesses missed to the total number of last level cache accesses. This gives an indication of the effectiveness of the last level cache for read traffic. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a system level cache.",
+        "MetricGroup": "Miss_Ratio;LL_Cache_Effectiveness",
+        "ScaleUnit": "100percent of cache accesses"
+    },
+    {
+        "MetricName": "ll_cache_read_mpki",
+        "MetricExpr": "LL_CACHE_MISS_RD / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of last level cache read accesses missed per thousand instructions executed.",
+        "MetricGroup": "MPKI;LL_Cache_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "load_average_latency",
+        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS_RD",
+        "BriefDescription": "This metric measures the average latency of load operations in CPU cycles",
+        "MetricGroup": "Average_Latency",
+        "ScaleUnit": "1cycles"
+    },
+    {
+        "MetricName": "load_ls_percentage",
+        "MetricExpr": "LD_SPEC / LDST_SPEC * 100",
+        "BriefDescription": "This metric measures load operations as a percentage of load and store operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of load/store operations"
+    },
+    {
+        "MetricName": "load_percentage",
+        "MetricExpr": "LD_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures load operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "load_store_percentage",
+        "MetricExpr": "LDST_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures load and store operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "lse_atomics_ratio",
+        "MetricExpr": "LSE_LDST_SPEC / LDST_SPEC",
+        "BriefDescription": "This metric measures the ratio of LSE atomics instructions speculatively executed locally to the PE to the total load and store instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per load/store instruction"
+    },
+    {
+        "MetricName": "lse_load_ratio",
+        "MetricExpr": "LSE_LD_SPEC / LSE_LDST_SPEC",
+        "BriefDescription": "This metric measures the ratio of LSE load instructions speculatively executed to the total LSE instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per LSE instruction"
+    },
+    {
+        "MetricName": "lse_store_ratio",
+        "MetricExpr": "LSE_ST_SPEC / LSE_LDST_SPEC",
+        "BriefDescription": "This metric measures the ratio of LSE store instructions speculatively executed to the total LSE instructions.",
+        "MetricGroup": "Atomics_Effectiveness",
+        "ScaleUnit": "1per LSE instruction"
+    },
+    {
+        "MetricName": "lsu_port_utilization",
+        "MetricExpr": "IMP_OP_LSU_ISSUE / CPU_CYCLES",
+        "BriefDescription": "This metric measures the average number of load/store operations executed per cycle",
+        "MetricGroup": "Port_Utilization",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "mcq_stall_percentage",
+        "MetricExpr": "IMP_STALL_BACKEND_MCQ / STALL_BACKEND_CPUBOUND * 100",
+        "BriefDescription": "This metric measures the percentage of backend stall cycles where no commit queue resource was available",
+        "MetricGroup": "MCQ_Effectiveness",
+        "ScaleUnit": "1percent of backend stalls"
+    },
+    {
+        "MetricName": "nonsve_fp_ops_per_cycle",
+        "MetricExpr": "FP_FIXED_OPS_SPEC / CPU_CYCLES",
+        "BriefDescription": "This metric measures floating point operations per cycle in any precision performed by an instruction that is not an SVE instruction. Operations are counted by computation and by vector lanes, fused computations such as multiply-add count as twice per vector lane for example.",
+        "MetricGroup": "FP_Arithmetic_Intensity",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "rename_stall_flags_ratio",
+        "MetricExpr": "IMP_STALL_BACKEND_RENAME_FRF / (IMP_STALL_BACKEND_RENAME_VRF + IMP_STALL_BACKEND_RENAME_FRF + IMP_STALL_BACKEND_RENAME_GRF + IMP_STALL_BACKEND_RENAME_PDRF)",
+        "BriefDescription": "This metric measures the percentage of rename stall cycles due to flag register rename availability",
+        "MetricGroup": "Rename_Effectiveness",
+        "ScaleUnit": "1cycles per rename stall cycle"
+    },
+    {
+        "MetricName": "rename_stall_int_ratio",
+        "MetricExpr": "IMP_STALL_BACKEND_RENAME_GRF / (IMP_STALL_BACKEND_RENAME_VRF + IMP_STALL_BACKEND_RENAME_FRF + IMP_STALL_BACKEND_RENAME_GRF + IMP_STALL_BACKEND_RENAME_PDRF)",
+        "BriefDescription": "This metric measures the percentage of rename stall cycles due to GPR register rename availability",
+        "MetricGroup": "Rename_Effectiveness",
+        "ScaleUnit": "1cycles per rename stall cycle"
+    },
+    {
+        "MetricName": "rename_stall_pred_ratio",
+        "MetricExpr": "IMP_STALL_BACKEND_RENAME_PDRF / (IMP_STALL_BACKEND_RENAME_VRF + IMP_STALL_BACKEND_RENAME_FRF + IMP_STALL_BACKEND_RENAME_GRF + IMP_STALL_BACKEND_RENAME_PDRF)",
+        "BriefDescription": "This metric measures the percentage of rename stall cycles due to predicate register rename availability",
+        "MetricGroup": "Rename_Effectiveness",
+        "ScaleUnit": "1cycles per rename stall cycle"
+    },
+    {
+        "MetricName": "rename_stall_vec_ratio",
+        "MetricExpr": "IMP_STALL_BACKEND_RENAME_VRF / (IMP_STALL_BACKEND_RENAME_VRF + IMP_STALL_BACKEND_RENAME_FRF + IMP_STALL_BACKEND_RENAME_GRF + IMP_STALL_BACKEND_RENAME_PDRF)",
+        "BriefDescription": "This metric measures the percentage of rename stall cycles due to vector register rename availability",
+        "MetricGroup": "Rename_Effectiveness",
+        "ScaleUnit": "1cycles per rename stall cycles"
+    },
+    {
+        "ArchStdEvent": "retiring"
+    },
+    {
+        "MetricName": "scalar_fp_percentage",
+        "MetricExpr": "VFP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures scalar floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "simd_percentage",
+        "MetricExpr": "ASE_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures advanced SIMD operations as a percentage of total operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sm_active_cycles_ratio",
+        "MetricExpr": "SM_ACTIVE_CYCLES / CPU_CYCLES * 100",
+        "BriefDescription": "This metric measures the ratio of cycles when PSTATE.SM was enabled\nto the total number of CPU cycles.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "sme_percentage",
+        "MetricExpr": "SME_INST_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures Scalable Matrix extension data processing operations as a percentage\nof operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "std_port_utilization",
+        "MetricExpr": "IMP_OP_STD_ISSUE / CPU_CYCLES",
+        "BriefDescription": "This metric measures the average number of integer store data operations executed per cycle",
+        "MetricGroup": "Port_Utilization",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "store_ls_percentage",
+        "MetricExpr": "ST_SPEC / LDST_SPEC * 100",
+        "BriefDescription": "This metric measures store operations as a percentage of load and store operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of load/store operations"
+    },
+    {
+        "MetricName": "store_percentage",
+        "MetricExpr": "ST_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures store operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_fp_ops_per_cycle",
+        "MetricExpr": "FP_SCALE_OPS_SPEC / CPU_CYCLES",
+        "BriefDescription": "This metric measures floating point operations per cycle in any precision performed by SVE instructions. Operations are counted by computation and by vector lanes, fused computations such as multiply-add count as twice per vector lane for example.",
+        "MetricGroup": "FP_Arithmetic_Intensity",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "sve_percentage",
+        "MetricExpr": "SVE_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_empty_percentage",
+        "MetricExpr": "SVE_PRED_EMPTY_SPEC / SVE_PRED_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with no active predicates as a percentage of sve predicated operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_full_percentage",
+        "MetricExpr": "SVE_PRED_FULL_SPEC / SVE_PRED_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with all active predicates as a percentage of sve predicated operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_partial_percentage",
+        "MetricExpr": "SVE_PRED_PARTIAL_SPEC / SVE_PRED_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with at least one active predicates as a percentage of sve predicated operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_percentage",
+        "MetricExpr": "SVE_PRED_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with predicates as a percentage of operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "system_dram_mem_hit_ratio",
+        "MetricExpr": "IMP_DRAM_ACCESS / (L2D_CACHE_REFILL + L2I_CACHE_REFILL)",
+        "BriefDescription": "This metric measures the ratio of DRAM hits to the total memory accesses that missed\nin the private L2 cache of the core. This metric indicates that the workload is memory bound obtaining data from the local DRAM.",
+        "MetricGroup": "System_Memory_Effectiveness",
+        "ScaleUnit": "1per L2 cache refill"
+    },
+    {
+        "MetricName": "system_l3_cache_hit_ratio",
+        "MetricExpr": "L3D_CACHE_HIT / (L2D_CACHE_REFILL + L2I_CACHE_REFILL)",
+        "BriefDescription": "This metric measures the ratio of system L3 cache hits to the total memory accesses that missed\nin the private L2 cache of the core. This metric indicates that the workload is memory bound obtaining data from L3 cache.",
+        "MetricGroup": "System_Memory_Effectiveness",
+        "ScaleUnit": "1per L2 cache refill"
+    },
+    {
+        "MetricName": "system_llc_cache_hit_ratio",
+        "MetricExpr": "LL_CACHE_HIT / (L2D_CACHE_REFILL + L2I_CACHE_REFILL)",
+        "BriefDescription": "This metric measures the ratio of system last level cache hits to the total memory accesses that missed\nin the private L2 cache of the core. This metric indicates that the workload is memory bound obtaining data from system's last level cache.",
+        "MetricGroup": "System_Memory_Effectiveness",
+        "ScaleUnit": "1per L2 cache refill"
+    },
+    {
+        "MetricName": "system_peer_cluster_cache_hit_ratio",
+        "MetricExpr": "(DSNP_HIT + ISNP_HIT_RD) / (L2D_CACHE_REFILL + L2I_CACHE_REFILL)",
+        "BriefDescription": "This metric measures the ratio of peer cluster cache hits to the total memory accesses that missed\nin the private L2 cache of the core.\nThis metric indicates that the workload is memory bound obtaining data from peer cores in the compute cluster.",
+        "MetricGroup": "System_Memory_Effectiveness",
+        "ScaleUnit": "1per L2 cache refill"
+    },
+    {
+        "MetricName": "vpu_port_utilization",
+        "MetricExpr": "IMP_OP_VPU_ISSUE / CPU_CYCLES",
+        "BriefDescription": "This metric measures the average number of vector operations executed per cycle",
+        "MetricGroup": "Port_Utilization",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "za_active_cycles_ratio",
+        "MetricExpr": "ZA_ACTIVE / CPU_CYCLES * 100",
+        "BriefDescription": "This metric measures the ratio of cycles when PSTATE.ZA was enabled\nto the total number of CPU cycles.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/retired.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/retired.json
new file mode 100644
index 000000000000..0da831626e41
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/retired.json
@@ -0,0 +1,142 @@
+[
+    {
+        "ArchStdEvent": "SW_INCR",
+        "PublicDescription": "Counts software writes to the PMSWINC_EL0 (software PMU increment) register. The PMSWINC_EL0 register is a manually updated counter for use by application software.\n\nThis event could be used to measure any user program event, such as accesses to a particular data structure (by writing to the PMSWINC_EL0 register each time the data structure is accessed).\n\nTo use the PMSWINC_EL0 register and event, developers must insert instructions that write to the PMSWINC_EL0 register into the source code.\n\nSince the SW_INCR event records writes to the PMSWINC_EL0 register, there is no need to do a read/increment/write sequence to the PMSWINC_EL0 register."
+    },
+    {
+        "ArchStdEvent": "INST_RETIRED",
+        "PublicDescription": "Counts instructions that have been architecturally executed."
+    },
+    {
+        "ArchStdEvent": "CID_WRITE_RETIRED",
+        "PublicDescription": "Counts architecturally executed writes to the CONTEXTIDR_EL1 register, which usually contain the kernel PID and can be output with hardware trace."
+    },
+    {
+        "ArchStdEvent": "PC_WRITE_RETIRED",
+        "PublicDescription": "Counts branch instructions that caused a change of Program Counter, which effectively causes a change in the control flow of the program."
+    },
+    {
+        "ArchStdEvent": "BR_IMMED_RETIRED",
+        "PublicDescription": "Counts architecturally executed direct branches."
+    },
+    {
+        "ArchStdEvent": "BR_RETURN_RETIRED",
+        "PublicDescription": "Counts architecturally executed procedure returns."
+    },
+    {
+        "ArchStdEvent": "TTBR_WRITE_RETIRED",
+        "PublicDescription": "Counts architectural writes to TTBR0/1_EL1. If virtualization host extensions are enabled (by setting the HCR_EL2.E2H bit to 1), then accesses to TTBR0/1_EL1 that are redirected to TTBR0/1_EL2, or accesses to TTBR0/1_EL12, are counted. TTBRn registers are typically updated when the kernel is swapping user-space threads or applications."
+    },
+    {
+        "ArchStdEvent": "BR_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches, whether the branch is taken or not. Instructions that explicitly write to the PC are also counted. Note that exception generating instructions, exception return instructions and context synchronization instructions are not counted."
+    },
+    {
+        "ArchStdEvent": "BR_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts branches counted by BR_RETIRED which were mispredicted and caused a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "OP_RETIRED",
+        "PublicDescription": "Counts micro-operations that are architecturally executed. This is a count of number of micro-operations retired from the commit queue in a single cycle."
+    },
+    {
+        "ArchStdEvent": "BR_IMMED_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed direct branches that were taken."
+    },
+    {
+        "ArchStdEvent": "BR_INDNR_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branches excluding procedure returns that were taken."
+    },
+    {
+        "ArchStdEvent": "BR_IMMED_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed direct branches that were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_IMMED_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed direct branches that were mispredicted and caused a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "BR_IND_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branches including procedure returns that were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_IND_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branches including procedure returns that were mispredicted and caused a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "BR_RETURN_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed procedure returns that were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_RETURN_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed procedure returns that were mispredicted and caused a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "BR_INDNR_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branches excluding procedure returns that were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_INDNR_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branches excluding procedure returns that were mispredicted and caused a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "BR_TAKEN_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches that were taken and were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_TAKEN_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches that were taken and were mispredicted causing a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "BR_SKIP_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches that were not taken and were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_SKIP_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches that were not taken and were mispredicted causing a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "BR_PRED_RETIRED",
+        "PublicDescription": "Counts branch instructions counted by BR_RETIRED which were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_IND_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branches including procedure returns."
+    },
+    {
+        "ArchStdEvent": "BRNL_INDNR_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branch without link instructions, excluding return instructions, that were taken."
+    },
+    {
+        "ArchStdEvent": "BL_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed branch with link instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BRNL_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed branch without link instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BL_IND_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branch with link instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BRNL_IND_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed indirect branch without link instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BL_IMMED_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed direct branch with link instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BRNL_IMMED_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed direct branch without link instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BR_UNCOND_RETIRED",
+        "PublicDescription": "Counts architecturally executed unconditional branch instructions."
+    },
+    {
+        "ArchStdEvent": "BR_COND_RETIRED",
+        "PublicDescription": "Counts architecturally executed conditional branch instructions."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/spe.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/spe.json
new file mode 100644
index 000000000000..ca0217fa4681
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/spe.json
@@ -0,0 +1,42 @@
+[
+    {
+        "ArchStdEvent": "SAMPLE_POP",
+        "PublicDescription": "Counts statistical profiling sample population, the count of all operations that could be sampled but may or may not be chosen for sampling."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED",
+        "PublicDescription": "Counts statistical profiling samples taken for sampling."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FILTRATE",
+        "PublicDescription": "Counts statistical profiling samples taken which are not removed by filtering."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_COLLISION",
+        "PublicDescription": "Counts statistical profiling samples that have collided with a previous sample and so therefore not taken."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED_BR",
+        "PublicDescription": "Counts statistical profiling samples taken which are branches."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED_LD",
+        "PublicDescription": "Counts statistical profiling samples taken which are loads or load atomic operations."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED_ST",
+        "PublicDescription": "Counts statistical profiling samples taken which are stores or store atomic operations."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED_OP",
+        "PublicDescription": "Counts statistical profiling samples taken which are matching any operation type filters supported."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED_EVENT",
+        "PublicDescription": "Counts statistical profiling samples taken which are matching event packet filter constraints."
+    },
+    {
+        "ArchStdEvent": "SAMPLE_FEED_LAT",
+        "PublicDescription": "Counts statistical profiling samples taken which are exceeding minimum latency set by operation latency filter constraints."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/spec_operation.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/spec_operation.json
new file mode 100644
index 000000000000..8ceaa3293078
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/spec_operation.json
@@ -0,0 +1,216 @@
+[
+    {
+        "ArchStdEvent": "BR_MIS_PRED",
+        "PublicDescription": "Counts branches which are speculatively executed and mispredicted."
+    },
+    {
+        "ArchStdEvent": "BR_PRED",
+        "PublicDescription": "Counts all speculatively executed branches."
+    },
+    {
+        "ArchStdEvent": "INST_SPEC",
+        "PublicDescription": "Counts operations that have been speculatively executed."
+    },
+    {
+        "ArchStdEvent": "OP_SPEC",
+        "PublicDescription": "Counts micro-operations speculatively executed. This is the count of the number of micro-operations dispatched in a cycle."
+    },
+    {
+        "ArchStdEvent": "UNALIGNED_LD_SPEC",
+        "PublicDescription": "Counts unaligned memory read operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. The event does not count preload operations (PLD, PLI). This event is a subset of the UNALIGNED_LDST_SPEC event."
+    },
+    {
+        "ArchStdEvent": "UNALIGNED_ST_SPEC",
+        "PublicDescription": "Counts unaligned memory write operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. This event is a subset of the UNALIGNED_LDST_SPEC event."
+    },
+    {
+        "ArchStdEvent": "UNALIGNED_LDST_SPEC",
+        "PublicDescription": "Counts unaligned memory operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. This event is the sum of the UNALIGNED_ST_SPEC and UNALIGNED_LD_SPEC events."
+    },
+    {
+        "ArchStdEvent": "LDREX_SPEC",
+        "PublicDescription": "Counts Load-Exclusive operations that have been speculatively executed. For example: LDREX, LDX"
+    },
+    {
+        "ArchStdEvent": "STREX_PASS_SPEC",
+        "PublicDescription": "Counts store-exclusive operations that have been speculatively executed and have successfully completed the store operation."
+    },
+    {
+        "ArchStdEvent": "STREX_FAIL_SPEC",
+        "PublicDescription": "Counts store-exclusive operations that have been speculatively executed and have not successfully completed the store operation."
+    },
+    {
+        "ArchStdEvent": "STREX_SPEC",
+        "PublicDescription": "Counts store-exclusive operations that have been speculatively executed. This event is the sum of STREX_PASS_SPEC and STREX_FAIL_SPEC events."
+    },
+    {
+        "ArchStdEvent": "LD_SPEC",
+        "PublicDescription": "Counts speculatively executed load operations including Single Instruction Multiple Data (SIMD) load operations."
+    },
+    {
+        "ArchStdEvent": "ST_SPEC",
+        "PublicDescription": "Counts speculatively executed store operations including Single Instruction Multiple Data (SIMD) store operations."
+    },
+    {
+        "ArchStdEvent": "LDST_SPEC",
+        "PublicDescription": "Counts load and store operations that have been speculatively executed. Operations that perform a load and a store operation are counted only once in this counter"
+    },
+    {
+        "ArchStdEvent": "DP_SPEC",
+        "PublicDescription": "Counts speculatively executed logical or arithmetic instructions such as MOV/MVN operations."
+    },
+    {
+        "ArchStdEvent": "ASE_SPEC",
+        "PublicDescription": "The counter counts each operation counted by INST_SPEC that is an Advanced SIMD data-processing\noperation. It does not count SVE operations counted by SVE_SPEC, or SME operations counted by\nSME_SPEC."
+    },
+    {
+        "ArchStdEvent": "VFP_SPEC",
+        "PublicDescription": "Counts speculatively executed floating point operations. This event does not count operations that move data to or from floating point (vector) registers."
+    },
+    {
+        "ArchStdEvent": "PC_WRITE_SPEC",
+        "PublicDescription": "Counts speculatively executed operations which cause software changes of the PC. Those operations include all taken branch operations."
+    },
+    {
+        "ArchStdEvent": "CRYPTO_SPEC",
+        "PublicDescription": "Counts speculatively executed cryptographic operations except for PMULL and VMULL operations."
+    },
+    {
+        "ArchStdEvent": "BR_IMMED_SPEC",
+        "PublicDescription": "Counts direct branch operations which are speculatively executed."
+    },
+    {
+        "ArchStdEvent": "BR_RETURN_SPEC",
+        "PublicDescription": "Counts procedure return operations (RET, RETAA and RETAB) which are speculatively executed."
+    },
+    {
+        "ArchStdEvent": "BR_INDIRECT_SPEC",
+        "PublicDescription": "Counts indirect branch operations including procedure returns, which are speculatively executed. This includes operations that force a software change of the PC, other than exception-generating operations and direct branch instructions. Some examples of the instructions counted by this event include BR Xn, RET, etc..."
+    },
+    {
+        "ArchStdEvent": "ISB_SPEC",
+        "PublicDescription": "Counts ISB operations that are executed."
+    },
+    {
+        "ArchStdEvent": "DSB_SPEC",
+        "PublicDescription": "Counts DSB operations that are speculatively issued to Load/Store unit in the CPU."
+    },
+    {
+        "ArchStdEvent": "DMB_SPEC",
+        "PublicDescription": "Counts DMB operations that are speculatively issued to the Load/Store unit in the CPU. This event does not count implied barriers from load acquire/store release operations."
+    },
+    {
+        "ArchStdEvent": "CSDB_SPEC",
+        "PublicDescription": "Counts CSDB operations that are speculatively issued to the Load/Store unit in the CPU. This event does not count implied barriers from load acquire/store release operations."
+    },
+    {
+        "ArchStdEvent": "RC_LD_SPEC",
+        "PublicDescription": "Counts any load acquire operations that are speculatively executed. For example: LDAR, LDARH, LDARB"
+    },
+    {
+        "ArchStdEvent": "RC_ST_SPEC",
+        "PublicDescription": "Counts any store release operations that are speculatively executed. For example: STLR, STLRH, STLRB"
+    },
+    {
+        "PublicDescription": "The counter counts each operation that was issued to a streaming mode compute unit.\n\nThe definition of which operations are issued to a CME unit is IMPLEMENTATION DEFINED.\nThe maximum value by which the counter could increment by in a single cycle is IMPLEMENTATION\nDEFINED.",
+        "EventCode": "0x3218",
+        "EventName": "OP_CME_ISSUE",
+        "BriefDescription": "CME operation issued"
+    },
+    {
+        "PublicDescription": "The counter counts each instruction counted by SVE_INST_SPEC when the CPU executes in\nStreaming mode.",
+        "EventCode": "0x3219",
+        "EventName": "SSVE_INST_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE, including load and store"
+    },
+    {
+        "PublicDescription": "The counter counts each operation counted by SVE_SPEC specifically in Streaming\nmode.",
+        "EventCode": "0x321A",
+        "EventName": "SSVE_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE"
+    },
+    {
+        "ArchStdEvent": "SIMD_INST_SPEC",
+        "PublicDescription": "Counts speculatively executed operations that are SIMD or SVE vector operations or Advanced SIMD non-scalar operations."
+    },
+    {
+        "ArchStdEvent": "ASE_INST_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed operation due to an A64 Advanced SIMD\ninstruction.\n\nIt is IMPLEMENTATION DEFINED whether the counter counts operations due to Advanced SIMD\nscalar instructions."
+    },
+    {
+        "ArchStdEvent": "INT_SPEC",
+        "PublicDescription": "Counts speculatively executed integer arithmetic operations."
+    },
+    {
+        "ArchStdEvent": "SVE_SPEC",
+        "PublicDescription": "The counter counts each operation counted by INST_SPEC that is a scalable vector\ndata processing operation.\n\nIt does not count:\n\n- SME operations counted by SME_SPEC.\n- Neon operation counted by ASE_SPEC\n- Load/store operations"
+    },
+    {
+        "ArchStdEvent": "ASE_SVE_SPEC",
+        "PublicDescription": "The counter counts each operation counted by INST_SPEC that is an Advanced SIMD or scalable vector\ndata processing operation.\n\nIt does not count:\n\n- SME operations counted by SME_SPEC.\n- Load/store operations\n\nSee ASE_SPEC and SVE_SPEC for these classifications."
+    },
+    {
+        "ArchStdEvent": "SVE_LDST_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed load, store, or prefetch operation counted by any\nof SVE_LD_SPEC, SVE_PRF_SPEC, or SVE_ST_SPEC.\n\nThis includes Load/Store operations to Z register but does not count Load/Store operations to\nZT and ZA registers."
+    },
+    {
+        "ArchStdEvent": "SVE_LD_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed operation that reads from memory due to an SVE\nload instruction."
+    },
+    {
+        "ArchStdEvent": "SVE_ST_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed operation that writes to memory due to an SVE\nstore instruction."
+    },
+    {
+        "ArchStdEvent": "SVE_PRF_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed prefetch operation due to any of the following A64\ninstructions:\n\n- SVE: PRFB, PRFD, PRFH, or PRFW."
+    },
+    {
+        "ArchStdEvent": "PRF_SPEC",
+        "PublicDescription": "Counts speculatively executed operations that prefetch memory. For example: Scalar: PRFM, SVE: PRFB, PRFD, PRFH, or PRFW."
+    },
+    {
+        "ArchStdEvent": "CAS_NEAR_FAIL",
+        "PublicDescription": "Counts compare and swap instructions that executed locally to the PE and did not update the location accessed."
+    },
+    {
+        "ArchStdEvent": "CAS_NEAR_PASS",
+        "PublicDescription": "Counts compare and swap instructions that executed locally to the PE and updated the location accessed."
+    },
+    {
+        "ArchStdEvent": "CAS_NEAR_SPEC",
+        "PublicDescription": "Counts compare and swap instructions that executed locally to the PE."
+    },
+    {
+        "ArchStdEvent": "CAS_FAR_SPEC",
+        "PublicDescription": "Counts compare and swap instructions that did not execute locally to the PE."
+    },
+    {
+        "ArchStdEvent": "CAS_SPEC",
+        "PublicDescription": "Counts the total compare and swap instructions that were executed."
+    },
+    {
+        "ArchStdEvent": "LSE_LD_SPEC",
+        "PublicDescription": "Counts the total atomic memory instructions that return a value that were speculatively executed."
+    },
+    {
+        "ArchStdEvent": "LSE_ST_SPEC",
+        "PublicDescription": "Counts the total atomic memory instructions that do not return a value that were speculatively executed."
+    },
+    {
+        "ArchStdEvent": "LSE_LDST_SPEC",
+        "PublicDescription": "Counts the total atomic memory instructions that were speculatively executed."
+    },
+    {
+        "ArchStdEvent": "SE_SPEC",
+        "PublicDescription": "The counter counts each operation counted by INST_SPEC that is an Advanced SIMD, scalable vector\nextension, or scalable matrix extension data-processing operation.\n\nSee ASE_SVE_SPEC and SME_SPEC for these classifications."
+    },
+    {
+        "ArchStdEvent": "SME_INST_SPEC",
+        "PublicDescription": "The counter counts each speculatively executed operation counted by SE_INST_SPEC that is classified as an\nSME operation.\n\nOperations due to the following instructions are counted as SME operations:\n\n- Data-processing operations involving the ZA and ZT registers.\n- Load and store operations involving the ZA and ZT registers.\n\nOperations due to instructions added by FEAT_SME which involve the SVE registers but do not involve any\nZA or ZT registers are counted as SVE data-processing operations."
+    },
+    {
+        "ArchStdEvent": "SE_INST_SPEC",
+        "PublicDescription": "The counter counts each speculatively executed operation counted by INST_SPEC that is classified as an\nAdvanced SIMD, scalable vector extension, or scalable matrix extension operation.\n\nSee ASE_SVE_INST_SPEC and SME_INST_SPEC for these classifications"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/stall.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/stall.json
new file mode 100644
index 000000000000..173f74afad40
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/stall.json
@@ -0,0 +1,224 @@
+[
+    {
+        "ArchStdEvent": "STALL_FRONTEND",
+        "PublicDescription": "Counts cycles when frontend could not send any micro-operations to the rename stage because of frontend resource stalls caused by fetch memory latency or branch prediction flow stalls. STALL_FRONTEND_SLOTS counts SLOTS during the cycle when this event counts. STALL_SLOT_FRONTEND will count SLOTS when this event is counted on this CPU."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND",
+        "PublicDescription": "Counts cycles whenever the rename unit is unable to send any micro-operations to the backend of the pipeline because of backend resource constraints. Backend resource constraints can include issue stage fullness, execution stage fullness, or other internal pipeline resource fullness. All the backend slots were empty during the cycle when this event counts. STALL_SLOT_BACKEND will count SLOTS when this event is counted on this CPU."
+    },
+    {
+        "ArchStdEvent": "STALL",
+        "PublicDescription": "Counts cycles when no operations are sent to the rename unit from the frontend or from the rename unit to the backend for any reason (either frontend or backend stall). This event is the sum of STALL_FRONTEND and STALL_BACKEND STALL is a sum of STALL_FRONTEND and STALL_BACKEND on this CPU"
+    },
+    {
+        "ArchStdEvent": "STALL_SLOT_BACKEND",
+        "PublicDescription": "Counts slots per cycle in which no operations are sent from the rename unit to the backend due to backend resource constraints. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND counts at least 1. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND is SLOTS"
+    },
+    {
+        "ArchStdEvent": "STALL_SLOT_FRONTEND",
+        "PublicDescription": "Counts slots per cycle in which no operations are sent to the rename unit from the frontend due to frontend resource constraints. STALL_FRONTEND counts during the cycle when STALL_SLOT_FRONTEND is SLOTS"
+    },
+    {
+        "ArchStdEvent": "STALL_SLOT",
+        "PublicDescription": "Counts slots per cycle in which no operations are sent to the rename unit from the frontend or from the rename unit to the backend for any reason (either frontend or backend stall). STALL_SLOT is the sum of STALL_SLOT_FRONTEND and STALL_SLOT_BACKEND. STALL_SLOT is a sum of STALL_SLOT_FRONTEND and STALL_SLOT_BACKEND on this CPU"
+    },
+    {
+        "PublicDescription": "Counts the number of backend rename stall cycles due to the flag registers being full (FRF), that is, no flag registers are available.\nThis event counts when an operation is available to be sent to the backend but cannot be sent because all physical flag registers are in use.\nFlag registers store condition codes such as zero, carry, overflow, and negative flags. These registers are used for conditional execution,\ncomparisons, and arithmetic operations.",
+        "EventCode": "0x158",
+        "EventName": "IMP_STALL_BACKEND_RENAME_FRF",
+        "BriefDescription": "Backend rename stall due to no available flag registers"
+    },
+    {
+        "PublicDescription": "Counts the number of backend rename stall cycles due to the general purpose registers being full (GRF), that is, no general purpose registers are available.\nThis event counts when an operation is available to be sent to the backend but cannot be sent because all physical general purpose registers are in use.i\nThese registers store temporary data operands and computational results. Their availability is crucial to sustain instruction throughput.",
+        "EventCode": "0x159",
+        "EventName": "IMP_STALL_BACKEND_RENAME_GRF",
+        "BriefDescription": "Backend rename stall due to no available general purpose registers"
+    },
+    {
+        "PublicDescription": "Counts the number of backend rename stall cycles due to the vector registers being full (VRF), that is, no vector registers are available.\nThis event counts when an operation is available to be sent to the backend but cannot be sent because all physical vector registers are in use.\nVector registers store Single Instruction, Multiple DATA (SIMD) and Scalable Vector Extension (SVE) operations.\nTheir availability is critical to accelerate parallel computations.",
+        "EventCode": "0x15A",
+        "EventName": "IMP_STALL_BACKEND_RENAME_VRF",
+        "BriefDescription": "Backend rename stall due to no available vector registers"
+    },
+    {
+        "PublicDescription": "Counts the number of dispatch stall cycles due to simple integer issue queues (SX IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the SX IQ but it is full.",
+        "EventCode": "0x15C",
+        "EventName": "IMP_STALL_BACKEND_IQ_SX",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in simple integer issue queues"
+    },
+    {
+        "PublicDescription": "Counts the number of dispatch stall cycles due to complex integer issue queues (MX IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the MX IQ but it is full.",
+        "EventCode": "0x15D",
+        "EventName": "IMP_STALL_BACKEND_IQ_MX",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in complex integer issue queues"
+    },
+    {
+        "PublicDescription": "Counts the number of dispatch stall cycles due to load store issue queues (LS IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the LS IQ but it is full.",
+        "EventCode": "0x15E",
+        "EventName": "IMP_STALL_BACKEND_IQ_LS",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in load store issue queues"
+    },
+    {
+        "PublicDescription": "Counts the number of dispatch stall cycles due to vector issue queues (VX IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the VX IQ but it is full.",
+        "EventCode": "0x15F",
+        "EventName": "IMP_STALL_BACKEND_IQ_VX",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in vector issue queues"
+    },
+    {
+        "PublicDescription": "Counts cycles where the dispatch stage is stalled because the commit queue (MCQ) is full and cannot take any operations for execution.\nThe commit queue is responsible for managing the final stage of instruction execution, where instructions are retired in program order\nafter completing execution.",
+        "EventCode": "0x160",
+        "EventName": "IMP_STALL_BACKEND_MCQ",
+        "BriefDescription": "Backend dispatch stage stall, due to full commit queue"
+    },
+    {
+        "PublicDescription": "Counts the number of backend rename stall cycles due to the predicate registers being full (PDRF), that is, no predicate registers are available.",
+        "EventCode": "0x399",
+        "EventName": "IMP_STALL_BACKEND_RENAME_PDRF",
+        "BriefDescription": "Backend rename stall due to no available predicate registers"
+    },
+    {
+        "PublicDescription": "Counts cycles when backend is stalled even when operations are available\nfrom the frontend but at least one is not ready to be sent to the backend\nbecause a cpu resource other than renames or issue queues.",
+        "EventCode": "0x1338",
+        "EventName": "IMP_STALL_BACKEND_CPUBOUND_OTHER",
+        "BriefDescription": "Stall backend cpubound other than renames or issue queue"
+    },
+    {
+        "PublicDescription": "Counts cycles when the frontend did not send any micro-operations\nto the rename stage as the frontend is actively throttle throughput based on speculation around low confidence branches",
+        "EventCode": "0x3005",
+        "EventName": "IMP_STALL_FRONTEND_SPEC_THROT",
+        "BriefDescription": "Stall frontend cycles due to power throttling linked to low confidence branches"
+    },
+    {
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations\nto the rename stage as the frontend is recovering from a machine flush due to taken exceptions or other micro-architectural flushes\nnot related to branch mispredictions.",
+        "EventCode": "0x3006",
+        "EventName": "IMP_STALL_FRONTEND_FLUSH_CLEAR",
+        "BriefDescription": "Stall frontend flush cycles due to architectural or microarchitectural flushes"
+    },
+    {
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations\nto the rename stage as the frontend is recovering from a resteer due to branch mispredictions.",
+        "EventCode": "0x3007",
+        "EventName": "IMP_STALL_FRONTEND_FLUSH_RESTEER",
+        "BriefDescription": "Stall frontend flush cycles due to flush for branch mispredictions"
+    },
+    {
+        "PublicDescription": "Counts cycles when the backend did not accept any micro-operations\nas the backend is actively throttle throughput based on speculation around low confidence branches",
+        "EventCode": "0x3009",
+        "EventName": "IMP_STALL_BACKEND_SPEC_THROT",
+        "BriefDescription": "Stall backend cycles due to power throttling linked to low confidence branches"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by STALL_BACKEND_CPUBOUND when the PEs backend was stalled\ndue to SME instructions not able to progress, typically:\n\n- When waiting for CME unit arbitration\n- Because of CME unit backpressure\n- Because instructions cannot be sent to the CME unit due to dependencies, commit, etc.",
+        "EventCode": "0x3200",
+        "EventName": "STALL_BACKEND_BUSY_CME",
+        "BriefDescription": "Backend stall cycles, CME unit busy"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_BUSY_CME when the CME unit\ncauses backpressure and does not accept instructions.\n\nNotes:\n\n- This event counts independently of oldest instruction being ready to be sent\n  to the CME unit\n- This event does not count when the CPU is waiting for arbitration, and\n  STALL_BACKEND_BUSY_CME_ARB is counting.",
+        "EventCode": "0x3201",
+        "EventName": "STALL_BACKEND_BUSY_CMEBOUND",
+        "BriefDescription": "Backend stall cycles, CME unit backpressure"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_BUSY_CME when oldest SME\ninstruction cannot be sent because it is waiting for arbitration.",
+        "EventCode": "0x3202",
+        "EventName": "STALL_BACKEND_BUSY_CME_ARB",
+        "BriefDescription": "Backend stall cycles, CME unit arbitration"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by STALL_BACKEND_BUSY_CME when not\ncounted by STALL_BACKEND_BUSY_CME_BOUND or STALL_BACKEND_BUSY_CME_ARB.\n\nThis can typically be due to:\n\n- Instruction waiting for commit point being reached\n- A register dependency prevents the SSVE oldest instruction to be sent\n- A control packet needs to be sent",
+        "EventCode": "0x3203",
+        "EventName": "STALL_BACKEND_BUSY_CME_CPUBOUND",
+        "BriefDescription": "Backend stall cycles, CME unit stalled by CPU"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one Streaming SVE instruction is waiting for an entry being freed to be\nallocated into the LSRT.",
+        "EventCode": "0x320C",
+        "EventName": "STALL_BACKEND_MEM_CME_LSRT_FULL",
+        "BriefDescription": "Backend stall cycles, CME unit stalled on LSRT full"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when a barrier instruction\nis executed and waits for completions from SME load/store transactions.\n\nThis includes effect due to store-release or load-acquire semantic.",
+        "EventCode": "0x320D",
+        "EventName": "STALL_BACKEND_MEM_CME_BARRIER",
+        "BriefDescription": "Backend stall cycles, barrier stalled by CME unit"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one Streaming SVE load/store instruction is waiting for resolution from an address\nhazard. This could be used to detect cases for which the CPU and CME unit are making\noverlapping accesses, that is, both are accessing the same location, and the CME unit\ncannot accept the operation to preserve the ordering of memory effects for the location\nrequired by the architecture.",
+        "EventCode": "0x320E",
+        "EventName": "STALL_BACKEND_MEM_CME_HZ_ON_CPU",
+        "BriefDescription": "Backend stall cycles, CME unit stalled by CPU memory hazard"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one CPU load/store instruction is waiting for resolution from an address\nhazard. This could be used to detect cases for which the CPU and CME unit are making\noverlapping accesses, that is, both are accessing the same location, and the CPU\ncannot execute the operation to preserve the ordering of memory effects for the location\nrequired by the architecture.",
+        "EventCode": "0x320F",
+        "EventName": "STALL_BACKEND_MEM_CPU_HZ_ON_CME",
+        "BriefDescription": "Backend stall cycles, CPU stalled by CME unit memory hazard"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one Streaming SVE instruction is waiting for an entry being freed to be\nallocated into the LSRT or an address hazard to be resolved, or at least one CPU\nload/store instruction is waiting for resolution from an address\nhazard caused by Streaming SVE instruction.",
+        "EventCode": "0x3210",
+        "EventName": "STALL_BACKEND_MEM_CME",
+        "BriefDescription": "Backend stall cycles, CME unit stalled on memory hazard or LSRT full"
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_MEM",
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the last level core cache. Last level cache in this CPU is Level 2, hence this event counts in place of STALL_BACKEND_L2D"
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_MEMBOUND",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the rename stage due to resource constraints in the memory resources."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_L1I",
+        "PublicDescription": "Counts cycles when the frontend is stalled because there is an instruction fetch request pending in the level 1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_MEM",
+        "PublicDescription": "Counts cycles when the frontend is stalled because there is an instruction fetch request pending in the last level core cache. Last level cache in this CPU is Level 2, hence this event counts in place of STALL_FRONTEND_L2I"
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_TLB",
+        "PublicDescription": "Counts when the frontend is stalled on any TLB misses being handled. This event also counts the TLB accesses made by hardware prefetches."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_CPUBOUND",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the rename stage due to resource constraints in the CPU resources excluding memory resources."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_FLOW",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the rename stage due to resource constraints in the branch prediction unit."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_FLUSH",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the rename stage as the frontend is recovering from a machine flush or resteer. Example scenarios that cause a flush include branch mispredictions, taken exceptions, micro-architectural flush etc."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_MEMBOUND",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations due to resource constraints in the memory resources."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_L1D",
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the level 1 data cache."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_TLB",
+        "PublicDescription": "Counts cycles when the backend is stalled on any demand TLB misses being handled."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_ST",
+        "PublicDescription": "Counts cycles when the backend is stalled and there is a store that has not reached the pre-commit stage."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_CPUBOUND",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations due to any resource constraints in the CPU excluding memory resources."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_BUSY",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations because the issue queues are full to take any operations for execution."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_RENAME",
+        "PublicDescription": "Counts cycles when backend is stalled even when operations are available from the frontend but at least one is not ready to be sent to the backend because no rename register is available."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/sve.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/sve.json
new file mode 100644
index 000000000000..8cd52f60ea8b
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/sve.json
@@ -0,0 +1,84 @@
+[
+    {
+        "PublicDescription": "Counts operations counted by SVE_PRED_SPEC, but in Streaming mode only.\n\nNote: this counts SME operations requiring PSTATE.ZA to be set, including 2D operations.",
+        "EventCode": "0x3234",
+        "EventName": "SSVE_PRED_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE predicated"
+    },
+    {
+        "PublicDescription": "Counts operations counted by SVE_PRED_EMPTY_SPEC, but in Streaming mode only.",
+        "EventCode": "0x3235",
+        "EventName": "SSVE_PRED_EMPTY_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE predicated with no active predicates"
+    },
+    {
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with all\npredicate elements active, specifically in Streaming mode.",
+        "EventCode": "0x3236",
+        "EventName": "SSVE_PRED_FULL_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE predicated with all active predicates"
+    },
+    {
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with at least\none non active predicate elements, specifically in Streaming mode.",
+        "EventCode": "0x3237",
+        "EventName": "SSVE_PRED_NOT_FULL_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE predicated with no active or partially active predicates"
+    },
+    {
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with at least\none but not all active predicate elements, specifically in streaming\nmode.",
+        "EventCode": "0x3238",
+        "EventName": "SSVE_PRED_PARTIAL_SPEC",
+        "BriefDescription": "Operation speculatively executed, Streaming SVE predicated with partially active predicates"
+    },
+    {
+        "ArchStdEvent": "SVE_INST_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed operation due to an SVE instruction.\n\nIt is IMPLEMENTATION DEFINED whether the counter counts operations due to non-SIMD SVE\ninstructions.\n\nInstructions classified as SME instructions and counted by SME_INST_SPEC are not counted\nby this event."
+    },
+    {
+        "ArchStdEvent": "SVE_PRED_SPEC",
+        "PublicDescription": "Counts speculatively executed predicated SVE operations."
+    },
+    {
+        "ArchStdEvent": "SVE_PRED_EMPTY_SPEC",
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with no active predicate elements."
+    },
+    {
+        "ArchStdEvent": "SVE_PRED_FULL_SPEC",
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with all predicate elements active."
+    },
+    {
+        "ArchStdEvent": "SVE_PRED_PARTIAL_SPEC",
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with at least one but not all active predicate elements."
+    },
+    {
+        "ArchStdEvent": "SVE_UNPRED_SPEC",
+        "PublicDescription": "The counter counts each Speculatively executed SIMD data-processing, load, or store operation due\nto an SVE instruction without a Governing predicate operand.\n\nThis counts the SME operations requiring PSTATE.ZA to be set.  It does not count Advanced SIMD operations."
+    },
+    {
+        "ArchStdEvent": "SVE_PRED_NOT_FULL_SPEC",
+        "PublicDescription": "Counts speculatively executed predicated SVE operations with at least one non active predicate elements."
+    },
+    {
+        "ArchStdEvent": "SVE_LDFF_SPEC",
+        "PublicDescription": "Counts speculatively executed SVE first fault or non-fault load operations."
+    },
+    {
+        "ArchStdEvent": "SVE_LDFF_FAULT_SPEC",
+        "PublicDescription": "Counts speculatively executed SVE first fault or non-fault load operations that clear at least one bit in the FFR."
+    },
+    {
+        "ArchStdEvent": "ASE_SVE_INT8_SPEC",
+        "PublicDescription": "Counts speculatively executed Advanced SIMD or SVE integer operations with the largest data type an 8-bit integer."
+    },
+    {
+        "ArchStdEvent": "ASE_SVE_INT16_SPEC",
+        "PublicDescription": "Counts speculatively executed Advanced SIMD or SVE integer operations with the largest data type a 16-bit integer."
+    },
+    {
+        "ArchStdEvent": "ASE_SVE_INT32_SPEC",
+        "PublicDescription": "Counts speculatively executed Advanced SIMD or SVE integer operations with the largest data type a 32-bit integer."
+    },
+    {
+        "ArchStdEvent": "ASE_SVE_INT64_SPEC",
+        "PublicDescription": "Counts speculatively executed Advanced SIMD or SVE integer operations with the largest data type a 64-bit integer."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/system_debug.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/system_debug.json
new file mode 100644
index 000000000000..8d65ad3a9741
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/system_debug.json
@@ -0,0 +1,146 @@
+[
+    {
+        "PublicDescription": "Counts external snoop requests with opcode SnpDVMOp, one count per message, not one count per part.",
+        "EventCode": "0x3D00",
+        "EventName": "IMP_BUS_REQUEST_SN_DVM",
+        "BriefDescription": "External snoop with opcode SnpDVMOp"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests with DVM message type TLBI, one count per message, not one count per part.",
+        "EventCode": "0x3D01",
+        "EventName": "IMP_BUS_REQUEST_SN_DVM_TLBI",
+        "BriefDescription": "External snoop with DVM message type TLBI"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests with DVM message type ICI, one count per message, not one count per part.",
+        "EventCode": "0x3D02",
+        "EventName": "IMP_BUS_REQUEST_SN_DVM_ICI",
+        "BriefDescription": "External snoop with with DVM message type ICI"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency, not DVM.",
+        "EventCode": "0x3D03",
+        "EventName": "IMP_BUS_REQUEST_SN_COH",
+        "BriefDescription": "External snoop for data coherency"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency that will Invalidate PE caches (e.g. SnpUnique, SnpCleanInvalid, SnpMakeInvalid).",
+        "EventCode": "0x3D04",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_INV",
+        "BriefDescription": "External snoop for data coherency, Invalidate"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency that will downgrade dirty lines to clean in PE caches (e.g. SnpCleanShared).",
+        "EventCode": "0x3D05",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_CLN",
+        "BriefDescription": "External snoop for data coherency, Clean"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency that will downgrade Unique lines to Shared in PE caches (e.g SnpShared, SnpClean, SnpNotSharedDirty).",
+        "EventCode": "0x3D06",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_SHD",
+        "BriefDescription": "External snoop for data coherency, Shared"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency that will not cause a state change in PE caches (e.g. SnpOnce, SnpQuery).",
+        "EventCode": "0x3D07",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_NOP",
+        "BriefDescription": "External snoop for data coherency, No change"
+    },
+    {
+        "PublicDescription": "Counts external stashing snoop requests for data (e.g. SnpStashUnique).",
+        "EventCode": "0x3D08",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_STASH",
+        "BriefDescription": "External snoop for data stashing"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency that will Invalidate or downgrade to Shared PE caches (e.g. SnpPreferUnique).",
+        "EventCode": "0x3D09",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_PU",
+        "BriefDescription": "External snoop for data coherency, Invalidate or Share "
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency with ReturnToSrc attribute set.",
+        "EventCode": "0x3D0A",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_RTS",
+        "BriefDescription": "External snoop for data coherency, RTS"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests for data coherency with Forwarding (e.g. SnpUniqueFwd).",
+        "EventCode": "0x3D0B",
+        "EventName": "IMP_BUS_REQUEST_SN_COH_FWD",
+        "BriefDescription": "External snoop for data coherency, Forwarding"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that caused PE to send data directly to the requesting node.",
+        "EventCode": "0x3D0C",
+        "EventName": "IMP_BUS_ACCESS_SN_COMPDATA",
+        "BriefDescription": "External snoop, Node"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that caused PE to send data to the HN.",
+        "EventCode": "0x3D0D",
+        "EventName": "IMP_BUS_ACCESS_SN_SNPRESPDATA",
+        "BriefDescription": "External snoop, HN"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that caused PE to send data to the HN due to ReturnToSrc being set.",
+        "EventCode": "0x3D0E",
+        "EventName": "IMP_BUS_ACCESS_SN_SNPRESPDATA_RTS",
+        "BriefDescription": "External snoop, HN RTS"
+    },
+    {
+        "PublicDescription": "Counts external snoop stash caused PE to send data to the HN with a DataPull indication, counts once per message, not once per FLIT.",
+        "EventCode": "0x3D0F",
+        "EventName": "IMP_BUS_ACCESS_SN_SNPRESPDATA_DATAPULL",
+        "BriefDescription": "External snoop, HN DataPull"
+    },
+    {
+        "PublicDescription": "Counts responses to external snoop requests.",
+        "EventCode": "0x3D10",
+        "EventName": "IMP_BUS_RESP_SN_SNPRESP",
+        "BriefDescription": "Response to external snoop"
+    },
+    {
+        "PublicDescription": "Counts responses to external snoop requests, data pull.",
+        "EventCode": "0x3D11",
+        "EventName": "IMP_BUS_RESP_SN_DATAPULL",
+        "BriefDescription": "Response to external snoop, data pull"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that caused an L2 data cache state change from a valid state to Invalid.",
+        "EventCode": "0x3D12",
+        "EventName": "IMP_L2D_CACHE_SNP_COH_INV",
+        "BriefDescription": "External snoop state change to invalid"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that caused an L2 data cache state change from UD or UC to SC.",
+        "EventCode": "0x3D13",
+        "EventName": "IMP_L2D_CACHE_SNP_COH_SHD",
+        "BriefDescription": "External snoop state change to shared"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that caused an L2 data cache state change from UD to UC.",
+        "EventCode": "0x3D14",
+        "EventName": "IMP_L2D_CACHE_SNP_COH_CLN",
+        "BriefDescription": "External snoop state change to clean"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that hit in L2 data cache that do not cause a state change.",
+        "EventCode": "0x3D15",
+        "EventName": "IMP_L2D_CACHE_SNP_COH_NOP",
+        "BriefDescription": "External snoop hit, no state change"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests that missed in L2 data cache.",
+        "EventCode": "0x3D16",
+        "EventName": "IMP_L2D_CACHE_SNP_COH_MISS",
+        "BriefDescription": "External snoop miss"
+    },
+    {
+        "PublicDescription": "Counts external snoop requests, DVMSYNC, one count per message, not one count per part.",
+        "EventCode": "0x3D17",
+        "EventName": "IMP_BUS_REQUEST_SN_DVM_SYNC",
+        "BriefDescription": "External snoop, DVMSYNC"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/tlb.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/tlb.json
new file mode 100644
index 000000000000..8be7e0d15013
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/tlb.json
@@ -0,0 +1,160 @@
+[
+    {
+        "ArchStdEvent": "L1I_TLB_REFILL",
+        "PublicDescription": "Counts level 1 instruction TLB refills from any Instruction fetch. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_REFILL",
+        "PublicDescription": "Counts level 1 data TLB accesses that resulted in TLB refills. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an AT(address translation) instruction. This event is the sum of the L1D_TLB_REFILL_RD and L1D_TLB_REFILL_WR events."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB",
+        "PublicDescription": "Counts level 1 data TLB accesses caused by any memory load or store operation. Note that load or store instructions can be broken up into multiple memory operations. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L1I_TLB",
+        "PublicDescription": "Counts level 1 instruction TLB accesses, whether the access hits or misses in the TLB. This event counts both demand accesses and prefetch or preload generated accesses. This event is a superset of the L1I_TLB_REFILL event."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB_REFILL",
+        "PublicDescription": "Counts level 2 TLB refills caused by memory operations from both data and instruction fetch, except for those caused by TLB maintenance operations and hardware prefetches."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB",
+        "PublicDescription": "Counts level 2 TLB accesses except those caused by TLB maintenance operations. This event is the sum of the L2D_TLB_RD and L2D_TLB_WR events."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations. This event does not include prefetches."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations. This event does not include prefetches."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_REFILL_RD",
+        "PublicDescription": "Counts level 1 data TLB refills caused by memory read operations. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an Address Translation (AT) instruction. This event is a subset of the L1D_TLB_REFILL event."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_REFILL_WR",
+        "PublicDescription": "Counts level 1 data TLB refills caused by data side memory write operations. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count with an access from an Address Translation (AT) instruction. This event is a subset of the L1D_TLB_REFILL event."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_RD",
+        "PublicDescription": "Counts level 1 data TLB accesses caused by memory read operations. This event counts whether the access hits or misses in the TLB. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_WR",
+        "PublicDescription": "Counts any L1 data side TLB accesses caused by memory write operations. This event counts whether the access hits or misses in the TLB. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB_REFILL_RD",
+        "PublicDescription": "Counts level 2 TLB refills caused by memory read operations from both data and instruction fetch except for those caused by TLB maintenance operations or hardware prefetches. This event is a subset of the L2D_TLB_REFILL event."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB_REFILL_WR",
+        "PublicDescription": "Counts level 2 TLB refills caused by memory write operations from both data and instruction fetch except for those caused by TLB maintenance operations. This event is a subset of the L2D_TLB_REFILL event."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB_RD",
+        "PublicDescription": "Counts level 2 TLB accesses caused by memory read operations from both data and instruction fetch except for those caused by TLB maintenance operations. This event is a subset of the L2D_TLB event."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB_WR",
+        "PublicDescription": "Counts level 2 TLB accesses caused by memory write operations from both data and instruction fetch except for those caused by TLB maintenance operations. This event is a subset of the L2D_TLB event."
+    },
+    {
+        "PublicDescription": "Counts the number of L2 Unified TLB refills that occur because of a prefetched read, including hardware and software prefetched reads. It counts both data and instructions.",
+        "EventCode": "0x10F",
+        "EventName": "IMP_MMU_L2_TLB_REFILL_PREFETCH_READ",
+        "BriefDescription": "Level 2 data TLB refill, read, prefetch"
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_PERCYC",
+        "PublicDescription": "Counts the number of data translation table walks in progress per cycle."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_PERCYC",
+        "PublicDescription": "Counts the number of instruction translation table walks in progress per cycle."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_RW",
+        "PublicDescription": "Counts level 1 data TLB demand accesses caused by memory read or write operations. This event counts whether the access hits or misses in the TLB. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L1I_TLB_RD",
+        "PublicDescription": "Counts level 1 instruction TLB demand accesses whether the access hits or misses in the TLB."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_PRFM",
+        "PublicDescription": "Counts level 1 data TLB accesses generated by software prefetch or preload memory accesses. Load or store instructions can be broken into multiple memory operations. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L1I_TLB_PRFM",
+        "PublicDescription": "Counts level 1 instruction TLB accesses generated by software preload or prefetch instructions. This event counts whether the access hits or misses in the TLB. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_HWUPD",
+        "PublicDescription": "Counts number of memory accesses triggered by a data translation table walk and performing an update of a translation table entry. Memory accesses are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that this event counts accesses triggered by software preloads, but not accesses triggered by hardware prefetchers."
+    },
+    {
+        "ArchStdEvent": "ITLB_HWUPD",
+        "PublicDescription": "Counts number of memory accesses triggered by an instruction translation table walk and performing an update of a translation table entry. Memory accesses are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD."
+    },
+    {
+        "ArchStdEvent": "DTLB_STEP",
+        "PublicDescription": "Counts number of memory accesses triggered by a demand data translation table walk and performing a read of a translation table entry. Memory accesses are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that this event counts accesses triggered by software preloads, but not accesses triggered by hardware prefetchers."
+    },
+    {
+        "ArchStdEvent": "ITLB_STEP",
+        "PublicDescription": "Counts number of memory accesses triggered by an instruction translation table walk and performing a read of a translation table entry. Memory accesses are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_LARGE",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and yielding a large page. The set of large pages is defined as all pages with a final size higher than or equal to 2MB. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. If DTLB_WALK_BLOCK is implemented, then it is an alias for this event in this family. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_LARGE",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and yielding a large page. The set of large pages is defined as all pages with a final size higher than or equal to 2MB. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. In this family, this is equal to ITLB_WALK_BLOCK event. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_SMALL",
+        "PublicDescription": "Counts number of data translation table walks caused by a miss in the L2 TLB and yielding a small page. The set of small pages is defined as all pages with a final size lower than 2MB. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. If DTLB_WALK_PAGE event is implemented, then it is an alias for this event in this family. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_SMALL",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and yielding a small page. The set of small pages is defined as all pages with a final size lower than 2MB. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. In this family, this is equal to ITLB_WALK_PAGE event. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_RW",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_RD",
+        "PublicDescription": "Counts number of demand instruction translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_PRFM",
+        "PublicDescription": "Counts number of software prefetches or preloads generated data translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_PRFM",
+        "PublicDescription": "Counts number of software prefetches or preloads generated instruction translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_BLOCK",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and yielding a block descriptor at level 1 or level 2 of the translation. This means that the walk yielded a final size higher than or equal to 2MB. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. In this family, this is an alias to DTLB_WALK_LARGE event. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_BLOCK",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and yielding a block descriptor at level 1 or level 2 of the translation. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. In this family, this is equal to ITLB_WALK_LARGE event. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_PAGE",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and yielding a page descriptor at level 3 of the translation. This means that the walk yielded a final size lower than 2MB. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. In this family, this is an alias to DTLB_WALK_SMALL event. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_PAGE",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and yielding a page descriptor at level 3 of the translation. Translation table walks that end up taking a translation fault are not counted, as the page size would be undefined in that case. In this family, this is equal to ITLB_WALK_SMALL event. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/trace.json b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/trace.json
new file mode 100644
index 000000000000..98f6fabfebc7
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c2-ultra/trace.json
@@ -0,0 +1,38 @@
+[
+    {
+        "ArchStdEvent": "TRB_WRAP",
+        "PublicDescription": "This event is generated each time the current write pointer is wrapped to the base pointer."
+    },
+    {
+        "ArchStdEvent": "TRCEXTOUT0",
+        "PublicDescription": "This event is generated each time an event is signaled by ETE external event 0."
+    },
+    {
+        "ArchStdEvent": "TRCEXTOUT1",
+        "PublicDescription": "This event is generated each time an event is signaled by ETE external event 1."
+    },
+    {
+        "ArchStdEvent": "TRCEXTOUT2",
+        "PublicDescription": "This event is generated each time an event is signaled by ETE external event 2."
+    },
+    {
+        "ArchStdEvent": "TRCEXTOUT3",
+        "PublicDescription": "This event is generated each time an event is signaled by ETE external event 3."
+    },
+    {
+        "ArchStdEvent": "CTI_TRIGOUT4",
+        "PublicDescription": "This event is generated each time an event is signaled on CTI output trigger 4."
+    },
+    {
+        "ArchStdEvent": "CTI_TRIGOUT5",
+        "PublicDescription": "This event is generated each time an event is signaled on CTI output trigger 5."
+    },
+    {
+        "ArchStdEvent": "CTI_TRIGOUT6",
+        "PublicDescription": "This event is generated each time an event is signaled on CTI output trigger 6."
+    },
+    {
+        "ArchStdEvent": "CTI_TRIGOUT7",
+        "PublicDescription": "This event is generated each time an event is signaled on CTI output trigger 7."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/mapfile.csv b/tools/perf/pmu-events/arch/arm64/mapfile.csv
index 7be589993034..e2fd71953064 100644
--- a/tools/perf/pmu-events/arch/arm64/mapfile.csv
+++ b/tools/perf/pmu-events/arch/arm64/mapfile.csv
@@ -44,6 +44,7 @@
 0x00000000410fd8c0,v1,arm/c1-ultra,core
 0x00000000410fd8e0,v1,arm/neoverse-n3,core
 0x00000000410fd900,v1,arm/c1-premium,core
+0x00000000410fd960,v1,arm/c2-ultra,core
 0x00000000420f5160,v1,cavium/thunderx2,core
 0x00000000430f0af0,v1,cavium/thunderx2,core
 0x00000000460f0010,v1,fujitsu/a64fx,core

-- 
2.43.0

