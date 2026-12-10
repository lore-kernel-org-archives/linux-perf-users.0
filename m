Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917143;
	b=1J/v+t+L6YF6itLqRCJQIu8gO7elI94aab6qCgG+jhjuvawmZ4gBHYh9WeLYYF1Sn/Lu
	 gYvzh9cbnjdfCJVt1loTwO51Tbq1N1ihKngwpJ9oie7ynCbnwCGSe0uJh3luGN+PsARhk
	 kC1tPgPr4LACMbRg+7HC9grfJivEwtIntu6Csxo3KFpXN2EONhr7+qEF0JylbYyYVNVWh
	 iYRO1+ELRK5Pxplw/3RmcPYjG8dpJVUuyFQc7WHco+HOW0RC0M/XFMNcEBT7MwIUw7BFB
	 jEcrrH4y86pk/EOO1TSsnNVngjwtA1jBZASmitIE57HOMX9ZfAcKosZ6HqxWHiwaRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=D3lHabdoF0enIoNmfdNCw0dGlJEE7rqHzxo76mrlA6g=;
	b=AIl1lcVnv9txR2jkImuAjB0qZRJl3GUYcrNilcWWtAaa2T/MSCwpluW5YgiNPqtLlUVt
	 3seBvSd8cWhN7pk675v8xzTx0b4EWCH5ehDUUh7p6xwaoZQ8bSzrMfwz3vWqivdbEe9Yr
	 AL29dUvVfwfFMvunEU7bd7BfNpsDa+CKqNHTT04tbxlrkDI+dl3ScSa7VWbeXRfo4mQLm
	 G2ropCNvMGuG5XMtY3f+RncUPxArDb95/rBZf9N/J4rFhqm38Sb7Z/6iqcFrMUNXH0jXc
	 ro4Ad6PdgBT/NDvJRne6aOJFLRtUqwqfTmZW5iGRV5BX3faFrwuywo27dGj6fFcUsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wzoadw2W;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B0060A3818
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B0060A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wzoadw2W
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so667784f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917140; x=1797521940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3lHabdoF0enIoNmfdNCw0dGlJEE7rqHzxo76mrlA6g=;
        b=Wzoadw2WY5Dbgfmj1NDAE5nqhh+owa+yiVo32q2Prh76a9hMGRH6AzxufiIWVfAlVp
         OWc/OH0Vdyte3O7X/vot1ieX3ZTA1Paejt12EMQIpUiMMw0l/mbJfKliHsMz36hm5pIh
         Im2TJEuC8ZNpDTm/7gSqi+5OnAEHVJwRVWOHoE9braK6NigmUwbxnHDkDPc+05YqxWMf
         Vf6H1sUd0sCj5Q4Eu3Dll+U5l/Ba9AfnHlydbntzXJctKBGVzHatcHTV4+Hsvg/LLaUh
         nMYQBS5M+QHOhYeHHSrYgKSD5japnImIFGePrRv6gIIh74xit34WiT9FtDP0imAKr0mp
         BMeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917140; x=1797521940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3lHabdoF0enIoNmfdNCw0dGlJEE7rqHzxo76mrlA6g=;
        b=ETnC+Y1om9tjwqotAdnhVo3ajwih0RfB1y6ody6wHip5rWJnpQdfwhNmrghu2Oyn93
         B+EX5RfH1sVkgEzmakuImQs09/MmPMvuKxTtSxCcPGl4ItuQUaeXeSzcrWQZSxscGFDU
         6Xj5K8Hg0fvJS+9molYMRIjqmLNR253JPMpXnzjfKGZDdMeOUcomEPrBizUXLqEqxa/L
         sJoM/b5+b47G0f5fkaVBopv28O7Dsu9l1WfG36A0/rN4l2/eX6mvj1gt0mcntSSxF6pk
         FH0V6VPGpX69r8i2x4FNxdPd5Foxx++8yMLw0NSXXxEbidjUBRi2zRDCxjNh5nbFmV9O
         pTUA==
X-Gm-Message-State: AB4q+uEmflQJXObhYiveXQdM5ri/7DjFh/u3xCLqkjg2rubFxV6+l5bJ
	ZLLc8vkfIJJLPeRGmUPui0JkvXtAzUbfsln+w/EzfDtTpuY6eCN+Cmt/xmkcMPStgQk=
X-Gm-Gg: AZFdTZcpIrRvZUBGMQktW6NKXN1EN3/Vlb7TO0TzYw2531BZVUboyGLYWyLDvpaeaWf
	13nC/SwHdwTns2+3dCgNQ6T0Cyuv8+ZhSAS1XTDZw2WW4EfGqeiqOJ05mkfa93x6N0+nEcjV6SW
	AYbBql7oWKn04ZpP0dnHogC8ELsDtwQFf9GxmUdiIRaVsp8CUF5k24Oe31cLMAzmvn8/P0yl0sm
	yae1kbmO/FDP0jCk8QeofZ7OvlPZ/Ti1B4lMhC3iSrmyBfRsZfB9go6wazNW0NCe2bLIOVOYltP
	WAIEhSBOhsy2PVQh8ZM8HTqklgP8Ge5yuqhjpTpHYYF3MuI+3qD9hqRmKljwXy3/VG/XR0MfItF
	mU857VAydzu9ucPyr4M86MlhusW5nSS8SzrJ2OHTt6Ft4zZQ9U2DsJOjkPBpj5X5cfay8IXmeGT
	YjZH4jdn36EJnHoe2KFiyCgaVqMdvPvXCfW1V9hYA74T8zpO+88zWZryMDcxY6ALQD/NR8MYLBh
	GSCnqEuvw/rlEKPlwl+iR95X6vMJT9141IeghBq7UHOsdKYFlxzTihMlhUxC/EjQETZNInCFz8z
	1+HcdM2avQ+2cHG0gvqjyovJCaj5MxMS
X-Received: by 2002:a5d:5d0c:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4e18af040aamr6387765f8f.24.1796917137993;
        Thu, 10 Dec 2026 07:38:57 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:57 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:38 +0000
Subject: [PATCH 09/13] perf vendor events arm64: Add C1-Nano events and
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
Message-Id: <20261210-james-perf-c1-events-v1-9-cd73d5864fa1@linaro.org>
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

Generate perf json for c1-nano using the following command:
```
$ telemetry-solution/tools/perf_json_generator/generate.py \
  tools/perf/ --telemetry-files \
  telemetry-solution/data/pmu/cpu/specifications/lumex/arm_c1_nano_r0p0_pmu.json
```

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../pmu-events/arch/arm64/arm/c1-nano/bus.json     |  34 +
 .../arch/arm64/arm/c1-nano/coherency.json          |  62 ++
 .../arch/arm64/arm/c1-nano/exception.json          |  18 +
 .../pmu-events/arch/arm64/arm/c1-nano/general.json |  50 ++
 .../arch/arm64/arm/c1-nano/l1d_cache.json          | 114 +++
 .../arch/arm64/arm/c1-nano/l1i_cache.json          |  38 +
 .../arch/arm64/arm/c1-nano/l2_cache.json           | 282 +++++++
 .../arch/arm64/arm/c1-nano/l3_cache.json           | 106 +++
 .../arch/arm64/arm/c1-nano/ll_cache.json           |  30 +
 .../pmu-events/arch/arm64/arm/c1-nano/memory.json  |  70 ++
 .../pmu-events/arch/arm64/arm/c1-nano/metrics.json | 821 +++++++++++++++++++++
 .../pmu-events/arch/arm64/arm/c1-nano/non_pmu.json |  10 +
 .../pmu-events/arch/arm64/arm/c1-nano/retired.json | 178 +++++
 .../pmu-events/arch/arm64/arm/c1-nano/spe.json     |  42 ++
 .../arch/arm64/arm/c1-nano/spec_operation.json     | 208 ++++++
 .../pmu-events/arch/arm64/arm/c1-nano/stall.json   | 244 ++++++
 .../pmu-events/arch/arm64/arm/c1-nano/sve.json     |  96 +++
 .../pmu-events/arch/arm64/arm/c1-nano/tlb.json     | 122 +++
 .../pmu-events/arch/arm64/arm/c1-nano/trcext.json  |  34 +
 .../arch/arm64/common-and-microarch.json           | 380 ++++++++++
 tools/perf/pmu-events/arch/arm64/mapfile.csv       |   1 +
 21 files changed, 2940 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/bus.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/bus.json
new file mode 100644
index 000000000000..197ad1a38712
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/bus.json
@@ -0,0 +1,34 @@
+[
+    {
+        "ArchStdEvent": "BUS_ACCESS",
+        "PublicDescription": "Counts memory transactions issued by the CPU to the external bus. Each beat of data is counted individually. This event is the sum of BUS_ACCESS_RD and BUS_ACCESS_WR."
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
+        "PublicDescription": "The counter counts by the number of bus read transactions counted by BUS_REQ_RD in progress on each cycle."
+    },
+    {
+        "ArchStdEvent": "BUS_REQ_RD",
+        "PublicDescription": "Counts memory read requests issued by the complex to the downstream memory system."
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
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/coherency.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/coherency.json
new file mode 100644
index 000000000000..014e631881b3
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/coherency.json
@@ -0,0 +1,62 @@
+[
+    {
+        "ArchStdEvent": "ISNP_HIT_RD",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Instruction memory access that hits in a cache outside of the cache hierarchy of this PE."
+    },
+    {
+        "ArchStdEvent": "ISNP_HIT_NEAR_RD",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Instruction memory access counted by ISNP_HIT_RD that hits in a cache outside of the cache hierarchy of this PE in the local PE cluster."
+    },
+    {
+        "ArchStdEvent": "ISNP_HIT_FAR_RD",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Instruction memory access counted by ISNP_HIT_RD that hits in a cache outside the local PE cluster on the same device."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_RD",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-read operation counted by DSNP_HIT_RW that hits in a cache outside of the cache hierarchy of this PE."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_NEAR_RD",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-read operation counted by DSNP_HIT_RD that hits in a cache outside of the cache hierarchy of this PE in the local PE cluster."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_FAR_RD",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-read operation counted by DSNP_HIT_RD that hits in a cache outside the local PE cluster on the same device."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_WR",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-write operation counted by DSNP_HIT_RW that hits in a cache outside of the cache hierarchy of this PE."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_NEAR_WR",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-write operation counted by DSNP_HIT_WR that hits in a cache outside of the cache hierarchy of this PE in the local PE cluster."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_FAR_WR",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-write operation counted by DSNP_HIT_WR that hits in a cache outside the local PE cluster on the same device."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_RW",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-read operation or demand Memory-write operation that hits in a cache outside of the cache hierarchy of this PE."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_NEAR_RW",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-read operation or demand Memory-write operation counted by DSNP_HIT_RW that hits in a cache outside of the cache hierarchy of this PE in the local PE cluster."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_FAR_RW",
+        "PublicDescription": "The counter counts each snoop generated in response to a demand Memory-read operation or demand Memory-write operation counted by DSNP_HIT_RW that hits in a cache outside the local PE cluster on the same device."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT",
+        "PublicDescription": "The counter counts each snoop that hits in a cache outside of the cache hierarchy of this PE."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_NEAR",
+        "PublicDescription": "The counter counts each snoop counted by DSNP_HIT that hits in a cache outside of the cache hierarchy of this PE in the local PE cluster."
+    },
+    {
+        "ArchStdEvent": "DSNP_HIT_FAR",
+        "PublicDescription": "The counter counts each snoop counted by DSNP_HIT that hits in a cache outside the local PE cluster on the same device."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/exception.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/exception.json
new file mode 100644
index 000000000000..fbe580e15c2e
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/exception.json
@@ -0,0 +1,18 @@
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
+        "ArchStdEvent": "EXC_IRQ",
+        "PublicDescription": "Counts IRQ exceptions including the virtual IRQs that are taken locally."
+    },
+    {
+        "ArchStdEvent": "EXC_FIQ",
+        "PublicDescription": "Counts FIQ exceptions including the virtual FIQs that are taken locally."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/general.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/general.json
new file mode 100644
index 000000000000..f7e612a6746a
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/general.json
@@ -0,0 +1,50 @@
+[
+    {
+        "ArchStdEvent": "CPU_CYCLES",
+        "PublicDescription": "Counts CPU clock cycles (not timer cycles). The clock measured by this event is defined as the physical clock driving the CPU logic."
+    },
+    {
+        "PublicDescription": "The counter counts each cycle counted by `CPU_CYCLES` when `PSTATE.SM` was enabled.",
+        "EventCode": "0x3212",
+        "EventName": "SM_ACTIVE_CYCLES",
+        "BriefDescription": "Cycles PSTATE.SM enabled"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by CPU_CYCLES where the CPU had an granted\narbitration to the SME2 unit, such that the SME2 and Streaming SVE state of the CPU is held in that SME2 unit.\nIt does not count cycles during which a CPU has requested arbitration and is waiting for\nacknowledgement.",
+        "EventCode": "0x3213",
+        "EventName": "CYCLES_CME_ALLOC",
+        "BriefDescription": "Cycles SME2 unit allocated"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by CPU_CYCLES where the CPU is in waiting for arbitration\nwhile attempting to access the SME2 unit. If can be due an initial arbitration request or contention.",
+        "EventCode": "0x3214",
+        "EventName": "CYCLES_ARB_PENDING_CME",
+        "BriefDescription": "Cycles SME2 unit arbitration pending"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by CYCLES_ARB_PENDING_CME where the CPU is in waiting for\narbitration due to contention, when it was previously arbitrated to a SME2 unit but arbitration was\ngranted to another CPU.",
+        "EventCode": "0x3215",
+        "EventName": "CYCLES_CME_RECONNECT_PENDING",
+        "BriefDescription": "Cycles SME2 unit reconnect pending"
+    },
+    {
+        "PublicDescription": "The counter counts the number of times an arbitration to SME2 unit is requested, either an initial\nrequest, or a reconnect request due to contention.",
+        "EventCode": "0x3216",
+        "EventName": "ARB_CME_COUNT",
+        "BriefDescription": "SME2 unit arbitration requests"
+    },
+    {
+        "PublicDescription": "The counter counts the number of times the CPU needs to request arbitration following a\ndisconnect due to contention.",
+        "EventCode": "0x3217",
+        "EventName": "RECONNECT_CME_COUNT",
+        "BriefDescription": "SME2 unit reconnect requests"
+    },
+    {
+        "ArchStdEvent": "CNT_CYCLES",
+        "PublicDescription": "Counts constant frequency cycles"
+    },
+    {
+        "ArchStdEvent": "ZA_ACTIVE",
+        "PublicDescription": "The counter counts each cycle counted by CPU_CYCLES when PSTATE.ZA was enabled."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l1d_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l1d_cache.json
new file mode 100644
index 000000000000..6e9d86c4e800
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l1d_cache.json
@@ -0,0 +1,114 @@
+[
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL",
+        "PublicDescription": "Counts L1 data cache refills caused by speculatively executed load or store operations that missed in the L1 data cache. This event only counts one event per cache line."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE",
+        "PublicDescription": "Counts L1 data cache accesses from any load/store operations. Atomic operations that resolve in the CPUs caches (near atomic operations) counts as both a write access and read access. Each access to a cache line is counted including the multiple accesses caused by single instructions such as LDM or STM. Each access to other L1 data or unified memory structures, for example refill buffers, write buffers, and write-back buffers, are also counted."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WB",
+        "PublicDescription": "Counts write-backs of data from the L1 data cache to the L2 cache. This occurs when either a dirty cache line is evicted from L1 data cache and allocated in the L2 cache or dirty data is written to the L2 and possibly to the next level of cache. This event counts both victim cache line evictions and cache write-backs from snoops or cache maintenance operations. The following cache operations are not counted:\n\n1. Invalidations which do not result in data being transferred out of the L1 (such as evictions of clean data),\n2. Full line writes which write to L2 without writing L1, such as write streaming mode."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_LMISS_RD",
+        "PublicDescription": "Counts cache line refills into the L1 data cache from any memory read operations, that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_RD",
+        "PublicDescription": "Counts L1 data cache accesses from any load operation. Atomic load operations that resolve in the CPUs caches counts as both a write access and read access."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WR",
+        "PublicDescription": "Counts L1 data cache accesses generated by store operations. This event also counts accesses caused by a DC ZVA (data cache zero, specified by virtual address) instruction. Near atomic operations that resolve in the CPUs caches count as a write access and read access."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_RD",
+        "PublicDescription": "Counts L1 data cache refills caused by speculatively executed load instructions where the memory read operation misses in the L1 data cache. This event only counts one event per cache line."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_WR",
+        "PublicDescription": "Counts L1 data cache refills caused by speculatively executed store instructions where the memory write operation misses in the L1 data cache. This event only counts one event per cache line."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_INNER",
+        "PublicDescription": "Counts L1 data cache refills where the cache line data came from caches inside the immediate cluster of the core."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_OUTER",
+        "PublicDescription": "Counts L1 data cache refills for which the cache line data came from outside the immediate cluster of the core, like an SLC in the system interconnect or DRAM."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_WB_VICTIM",
+        "PublicDescription": "Counts cache line evictions from the L1 data cache caused by a new cache line allocation. This event does not count evictions caused by cache maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_RW",
+        "PublicDescription": "Counts L1 data demand cache accesses from any load or store operation. Near atomic operations that resolve in the CPUs caches counts as both a write access and read access."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_PRFM",
+        "PublicDescription": "Counts L1 data cache accesses from software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts L1 data cache refills where the cache line access was generated by software preload or prefetch instructions."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HWPRF",
+        "PublicDescription": "Counts L1 data cache accesses from any load/store operations generated by the hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_HWPRF",
+        "PublicDescription": "Counts L1 data cache refills where the cache line is requested by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HIT_RD",
+        "PublicDescription": "Counts cache line hits in the L1 data cache for memory read operations."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HIT_WR",
+        "PublicDescription": "Counts cache line hits in the L1 data cache for memory write operations."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HIT_RW",
+        "PublicDescription": "Counts cache line hits in the L1 data cache for memory read and write operations."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_HIT",
+        "PublicDescription": "Counts cache line hits in the L1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RD",
+        "PublicDescription": "Counts load data accesses that access the L1 data cache and hit in a line that is in the process of being loaded into the L1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_WR",
+        "PublicDescription": "Counts store data accesses that access the L1 data cache and hit in a line that is in the process of being loaded into the L1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RW",
+        "PublicDescription": "Counts load or store data accesses that access the L1 data cache and hit in a line that is in the process of being loaded into the L1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RD_FHWPRF",
+        "PublicDescription": "Counts the first load data access that accesses the L1 data cache and hits in a line that is in the process of being loaded into the L1 data cache by a hardware prefetch."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_WR_FHWPRF",
+        "PublicDescription": "Counts the first store data access that accesses the L1 data cache and hits in a line that is in the process of being loaded into the L1 data cache by a hardware prefetch."
+    },
+    {
+        "ArchStdEvent": "L1D_LFB_HIT_RW_FHWPRF",
+        "PublicDescription": "Counts first load or store data accesses that access the L1 data cache and hit in a line that is in the process of being loaded into the L1 data cache."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_PRF",
+        "PublicDescription": "Counts L1 data cache accesses from software preload or prefetch instructions or hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1D_CACHE_REFILL_PRF",
+        "PublicDescription": "Counts L1 data cache refills where the cache line is requested by software preload or prefetch instructions or hardware prefetcher."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l1i_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l1i_cache.json
new file mode 100644
index 000000000000..fc9aa6a56abd
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l1i_cache.json
@@ -0,0 +1,38 @@
+[
+    {
+        "ArchStdEvent": "L1I_CACHE_REFILL",
+        "PublicDescription": "Counts cache line refills in the L1 instruction cache caused by a missed instruction fetch. Instruction fetches may include accessing multiple instructions, but the single cache line allocation is counted once."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE",
+        "PublicDescription": "Counts instruction fetches which access the L1 instruction cache. Instruction cache accesses caused by cache maintenance operations are not counted."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_LMISS",
+        "PublicDescription": "Counts cache line refills into the L1 instruction cache, that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_RD",
+        "PublicDescription": "Counts demand instruction fetches which access the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_PRFM",
+        "PublicDescription": "Counts instruction fetches generated by software preload or prefetch instructions which access the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HWPRF",
+        "PublicDescription": "Counts instruction fetches which access the L1 instruction cache generated by the hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT_RD",
+        "PublicDescription": "Counts demand instruction fetches that access the L1 instruction cache and hit in the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L1I_CACHE_HIT",
+        "PublicDescription": "Counts instruction fetches that access the L1 instruction cache and hit in the L1 instruction cache. Instruction cache accesses caused by cache maintenance operations are not counted."
+    },
+    {
+        "ArchStdEvent": "L1I_LFB_HIT_RD",
+        "PublicDescription": "Counts demand instruction fetches that access the L1 instruction cache and hit in a line that is in the process of being loaded into the L1 instruction cache."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l2_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l2_cache.json
new file mode 100644
index 000000000000..92fce562b38a
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l2_cache.json
@@ -0,0 +1,282 @@
+[
+    {
+        "ArchStdEvent": "L2D_CACHE",
+        "PublicDescription": "Counts L2 cache accesses. L2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level caches or translation resolutions due to accesses. This event also counts write back of dirty data from L1 data cache to the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL",
+        "PublicDescription": "Counts L2 cache refills. L2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level caches or translation resolutions due to accesses. This event also counts write back of dirty data from L1 data cache to the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WB",
+        "PublicDescription": "Counts write-backs of data from the L2 cache to outside the CPU as a\nresult of either:\n\n  - a line being allocated into the L2 cache which then causes a line to\n    be evicted\n  - cache maintenance operations"
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_ALLOCATE",
+        "PublicDescription": "Counts memory write operations that write a full cache line into the L2 cache without fetching data from outside the L2 cache. These are allocations of cache lines in the L2 cache that are not refills counted by L2D_CACHE_REFILL."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE",
+        "PublicDescription": "Counts accesses to the L2 cache due to instruction accesses. L2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level instruction cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_REFILL",
+        "PublicDescription": "Counts L2 cache refills due to instruction accesses. L2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_RD",
+        "PublicDescription": "Counts L2 cache accesses due to memory read operations. level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the L1 caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WR",
+        "PublicDescription": "Counts L2 cache accesses due to memory write operations. level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the L1 caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_RD",
+        "PublicDescription": "Counts L2 cache refills due to demand memory read operations. level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the L1 caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_WR",
+        "PublicDescription": "Counts L2 cache refills due to memory write operations. level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the L1 caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_WB_VICTIM",
+        "PublicDescription": "Counts evictions from the L2 cache because of a line being allocated into the L2 cache."
+    },
+    {
+        "PublicDescription": "Counts L2 cache refills for accesses generated by the hardware correlating prefetcher, targeting the L2 cache.",
+        "EventCode": "0xD9",
+        "EventName": "IMP_L2D_CACHE_REFILL_HWPRF_CORRELATING",
+        "BriefDescription": "L2 cache refill, hardware correlating prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache refills for accesses generated by the hardware spatial prefetcher, targeting the L2 cache.",
+        "EventCode": "0xDA",
+        "EventName": "IMP_L2D_CACHE_REFILL_HWPRF_SPATIAL",
+        "BriefDescription": "L2 cache refill, hardware spatial prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache refills for accesses generated by the hardware offset prefetcher, targeting the L2 cache.",
+        "EventCode": "0xDB",
+        "EventName": "IMP_L2D_CACHE_REFILL_HWPRF_OFFSET",
+        "BriefDescription": "L2 cache refill, hardware offset prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits for accesses generated by hardware prefetchers targeting the L2 cache.",
+        "EventCode": "0x100",
+        "EventName": "IMP_L2D_CACHE_HIT_HWPRF",
+        "BriefDescription": "L2 cache hit, hardware prefetch access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits from L1D hardware prefetches.",
+        "EventCode": "0x101",
+        "EventName": "IMP_L2D_CACHE_HIT_L1DHWPRF",
+        "BriefDescription": "L2 cache hit on access, L1D hardware prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits due to L1 hardware prefetcher accesses which are the first hit on a cache line prefetched by an L2 hardware prefetcher into the L2 cache.",
+        "EventCode": "0x102",
+        "EventName": "IMP_L2D_CACHE_HIT_L1DHWPRF_FHWPRF",
+        "BriefDescription": "L2 cache first hit on access, L1D hardware prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits counted by either IMP_L2D_CACHE_HIT_HWPRF or L2D_CACHE_HIT_PRFM.",
+        "EventCode": "0x103",
+        "EventName": "IMP_L2D_CACHE_HIT_PRF",
+        "BriefDescription": "L2 cache hit, software or hardware prefetch access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations, which are the first demand hit on a cache line prefetched by the hardware correlating prefetcher into the L2 cache.",
+        "EventCode": "0x104",
+        "EventName": "IMP_L2D_CACHE_HIT_RD_FHWPRF_CORRELATING",
+        "BriefDescription": "L2 cache first hit on prefetched line, hardware correlating prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations, which are the first demand hit on a cache line prefetched by the hardware offset prefetcher into the L2 cache.",
+        "EventCode": "0x105",
+        "EventName": "IMP_L2D_CACHE_HIT_RD_FHWPRF_OFFSET",
+        "BriefDescription": "L2 cache first hit on prefetched line, hardware offset prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations, which are the first demand hit on a cache line prefetched by the hardware spatial prefetcher into the L2 cache.",
+        "EventCode": "0x106",
+        "EventName": "IMP_L2D_CACHE_HIT_RD_FHWPRF_SPATIAL",
+        "BriefDescription": "L2 cache first hit on prefetched line, hardware spatial prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations, which are the first demand hit on a cache line prefetched by the hardware stride prefetcher into the L2 cache.",
+        "EventCode": "0x107",
+        "EventName": "IMP_L2D_CACHE_HIT_RD_FHWPRF_STRIDE",
+        "BriefDescription": "L2 cache first hit on prefetched line, hardware stride prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations, which are the first demand hit on a cache line prefetched by the hardware TLB descriptor prefetcher into the L2 cache.",
+        "EventCode": "0x108",
+        "EventName": "IMP_L2D_CACHE_HIT_RD_FHWPRF_TLB",
+        "BriefDescription": "L2 cache first hit on prefetched line, hardware TLB descriptor prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache accesses generated by the hardware correlating prefetcher, targeting the L2 cache.",
+        "EventCode": "0x109",
+        "EventName": "IMP_L2D_CACHE_HWPRF_CORRELATING",
+        "BriefDescription": "L2 cache access, hardware correlating prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache accesses generated by the hardware offset prefetcher, targeting the L2 cache.",
+        "EventCode": "0x10A",
+        "EventName": "IMP_L2D_CACHE_HWPRF_OFFSET",
+        "BriefDescription": "L2 cache access, hardware offset prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache accesses generated by the hardware spatial prefetcher, targeting the L2 cache.",
+        "EventCode": "0x10B",
+        "EventName": "IMP_L2D_CACHE_HWPRF_SPATIAL",
+        "BriefDescription": "L2 cache access, hardware spatial prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache accesses generated by the hardware stride prefetcher, targeting the L2 cache.",
+        "EventCode": "0x10C",
+        "EventName": "IMP_L2D_CACHE_HWPRF_STRIDE",
+        "BriefDescription": "L2 cache access, hardware stride prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache accesses generated by the hardware TLB descriptor prefetcher, targeting the L2 cache.",
+        "EventCode": "0x10D",
+        "EventName": "IMP_L2D_CACHE_HWPRF_TLB",
+        "BriefDescription": "L2 cache access, hardware TLB descriptor prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache accesses from L1D hardware prefetches.",
+        "EventCode": "0x10E",
+        "EventName": "IMP_L2D_CACHE_L1DHWPRF",
+        "BriefDescription": "L2 cache access, L1D hardware prefetcher"
+    },
+    {
+        "PublicDescription": "Counts L2 cache refills for accesses generated by the hardware stride prefetcher, targeting the L2 cache.",
+        "EventCode": "0x10F",
+        "EventName": "IMP_L2D_CACHE_REFILL_HWPRF_STRIDE",
+        "BriefDescription": "L2 cache refill, hardware stride prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache refills for accesses generated by the hardware TLB descriptor prefetcher, targeting the L2 cache.",
+        "EventCode": "0x110",
+        "EventName": "IMP_L2D_CACHE_REFILL_HWPRF_TLB",
+        "BriefDescription": "L2 cache refill, hardware TLB descriptor prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts L2 cache refills for accesses from L1D hardware prefetches.",
+        "EventCode": "0x111",
+        "EventName": "IMP_L2D_CACHE_REFILL_L1DHWPRF",
+        "BriefDescription": "L2 cache refill, L1D hardware prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts L2 line-fill buffer first hits by L1 hardware prefetcher accesses, where the cache line was fetched by an L2 hardware prefetcher.",
+        "EventCode": "0x112",
+        "EventName": "IMP_L2D_LFB_HIT_L1DHWPRF_FHWPRF",
+        "BriefDescription": "L2 cache line-fill buffer hit on access, L1D hardware prefetcher"
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_LMISS_RD",
+        "PublicDescription": "Counts cache line refills into the L2 unified cache from any memory read operations that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_RW",
+        "PublicDescription": "Counts L2 cache demand accesses from any load/store operations or instruction fetches. L2 cache is a unified cache for data and instruction accesses, and so therefore accesses are either data accesses missed in L1 data cache or instruction fetches missed in the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_RD",
+        "PublicDescription": "Counts L2 cache accesses that are due to a demand instruction cache access."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_PRFM",
+        "PublicDescription": "Counts L2 cache accesses generated by software preload or prefetch instructions targeting the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_PRFM",
+        "PublicDescription": "NOT_IMPLEMENTED"
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_PRFM",
+        "PublicDescription": "Counts L2 cache refills for accesses generated by software preload or prefetch instructions targeting the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HWPRF",
+        "PublicDescription": "Counts L2 cache accesses generated by hardware prefetchers targeting the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_HWPRF",
+        "PublicDescription": "Counts L2 cache refills for accesses generated by hardware prefetchers targeting the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_HIT_RD",
+        "PublicDescription": "Counts L2I cache accesses that hit in the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_RD",
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_WR",
+        "PublicDescription": "Counts L2 cache hits due to memory write operations."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_RW",
+        "PublicDescription": "Counts L2 cache demand hits from any load/store operations or instruction fetches."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_RD_FHWPRF",
+        "PublicDescription": "Counts L2 cache hits due to demand memory read operations, which are the first demand hit on a cache line prefetched by a hardware prefetcher into the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_WR_FHWPRF",
+        "PublicDescription": "Counts L2 cache hits due to demand memory write operations, which are the first demand hit on a cache line prefetched by a hardware prefetcher into the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_RW_FHWPRF",
+        "PublicDescription": "Counts L2 cache hits due to demand memory operations, which are the first demand hit on a cache line prefetched by a hardware prefetcher into the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2I_CACHE_HIT",
+        "PublicDescription": "."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT",
+        "PublicDescription": "Counts L2 cache hits. For the L2D_CACHE_HIT events, an L2 cache hit is only counted if the operation is satisfied internally by L2 (i.e. no bus request, no snoop to lower level)."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_HIT_PRFM",
+        "PublicDescription": "Counts L2 cache hits for accesses generated by prefetch instructions targeting the L2 cache."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_RD",
+        "PublicDescription": "The counter counts each demand Memory-read operation that hits a recently fetched line that is in the process of being loaded into the L2 data or unified cache. This means it will not generate a new refill, but has to wait for the previous refill to complete."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_WR",
+        "PublicDescription": "The counter counts each demand Memory-write operation that hits a recently fetched line that is in the process of being loaded into the L2 data or unified cache. This means it will not generate a new refill, but has to wait for the previous refill to complete."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_RW",
+        "PublicDescription": "The counter counts each demand access that hits a recently fetched line that is in the process of being loaded into the L2 data or unified cache. This means it will not generate a new refill, but has to wait for the previous refill to complete."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_RD_FHWPRF",
+        "PublicDescription": "The counter counts each demand Memory-read operation line-fill buffer first hit counted by L2D_LFB_HIT_RD where the cache line was fetched by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_WR_FHWPRF",
+        "PublicDescription": "The counter counts each demand Memory-write operation line-fill buffer first hit counted by L2D_LFB_HIT_WR where the cache line was fetched by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L2D_LFB_HIT_RW_FHWPRF",
+        "PublicDescription": "The counter counts each demand access line-fill buffer first hit counted by L2D_LFB_HIT_RW where the cache line was fetched by a hardware prefetcher."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_PRF",
+        "PublicDescription": "Counts L2 cache accesses counted by either L2D_CACHE_HWPRF or L2D_CACHE_PRFM."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_PRF",
+        "PublicDescription": "Counts L2 cache refills counted by either L2D_CACHE_REFILL_HWPRF or L2D_CACHE_REFILL_PRFM."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l3_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l3_cache.json
new file mode 100644
index 000000000000..bb45e6afc98c
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l3_cache.json
@@ -0,0 +1,106 @@
+[
+    {
+        "ArchStdEvent": "L3D_CACHE_REFILL",
+        "PublicDescription": "Counts level 3 accesses that receive data from outside the L3 cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE",
+        "PublicDescription": "Counts level 3 cache accesses. level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_RD",
+        "PublicDescription": "The counter counts each access counted by L3D_CACHE that is a Memory-read operation."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_WR",
+        "PublicDescription": "Counts level 3 cache accesses due to memory write operations."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_REFILL_RD",
+        "PublicDescription": "Counts level 3 accesses that receive data from outside the L3 cache due to a Memory-read operation."
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses generated by the hardware stride prefetcher, targeting the level 3 cache.",
+        "EventCode": "0xDE",
+        "EventName": "IMP_L3D_CACHE_HWPRF_STRIDE",
+        "BriefDescription": "Level 3 cache access, hardware stride prefetcher"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses generated by the hardware offset prefetcher, targeting the level 3 cache.",
+        "EventCode": "0xDF",
+        "EventName": "IMP_L3D_CACHE_HWPRF_OFFSET",
+        "BriefDescription": "Level 3 cache access, hardware offset prefetcher"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L1D hardware prefetches.",
+        "EventCode": "0x120",
+        "EventName": "IMP_L3D_CACHE_L1DHWPRF",
+        "BriefDescription": "Level 3 cache access, L1D hardware prefetcher"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L1D hardware prefetches that receive data from outside the L3 cache.",
+        "EventCode": "0x122",
+        "EventName": "IMP_L3D_CACHE_REFILL_L1DHWPRF",
+        "BriefDescription": "Level 3 cache refill, L1D hardware prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L2D hardware prefetches that receive data from outside the L3 cache. Refer to child events for a breakdown.",
+        "EventCode": "0x123",
+        "EventName": "IMP_L3D_CACHE_REFILL_L2DHWPRF",
+        "BriefDescription": "Level 3 cache refill, L2D hardware prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L2D hardware correlating prefetches that receive data from outside the L3 cache.",
+        "EventCode": "0x124",
+        "EventName": "IMP_L3D_CACHE_REFILL_L2DHWPRF_CORRELATING",
+        "BriefDescription": "Level 3 cache refill, L2D hardware correlating prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L2D hardware offset prefetches that receive data from outside the L3 cache.",
+        "EventCode": "0x125",
+        "EventName": "IMP_L3D_CACHE_REFILL_L2DHWPRF_OFFSET",
+        "BriefDescription": "Level 3 cache refill, L2D hardware offset prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L2D hardware spatial prefetches that receive data from outside the L3 cache.",
+        "EventCode": "0x126",
+        "EventName": "IMP_L3D_CACHE_REFILL_L2DHWPRF_SPATIAL",
+        "BriefDescription": "Level 3 cache refill, L2D hardware spatial prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L2D hardware stride prefetches that receive data from outside the L3 cache.",
+        "EventCode": "0x127",
+        "EventName": "IMP_L3D_CACHE_REFILL_L2DHWPRF_STRIDE",
+        "BriefDescription": "Level 3 cache refill, L2D hardware stride prefetcher access"
+    },
+    {
+        "PublicDescription": "Counts level 3 cache accesses from L2D hardware TLB descriptor prefetches that receive data from outside the L3 cache.",
+        "EventCode": "0x128",
+        "EventName": "IMP_L3D_CACHE_REFILL_L2DHWPRF_TLB",
+        "BriefDescription": "Level 3 cache refill, L2D hardware TLB descriptor prefetcher access"
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_LMISS_RD",
+        "PublicDescription": "Counts any cache line refill into the level 3 cache from memory read operations that incurred additional latency."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_PRFM",
+        "PublicDescription": "Counts level 3 cache accesses generated by software preload or prefetch instructions targeting the level 3 cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_HWPRF",
+        "PublicDescription": "Counts level 3 cache accesses generated by hardware prefetchers targeting the level 3 cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_HIT_RD",
+        "PublicDescription": "The counter counts each demand read counted by L3D_CACHE_RD that hits in the Level 3 data or unified cache."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_HIT_RD_FHWPRF",
+        "PublicDescription": "The counter counts each first hit counted by L3D_CACHE_HIT_RW_FHWPRF that is a demand Memory-read operation."
+    },
+    {
+        "ArchStdEvent": "L3D_CACHE_PRF",
+        "PublicDescription": "Counts level 3 cache accesses counted by either L3D_CACHE_HWPRF or L3D_CACHE_PRFM."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/ll_cache.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/ll_cache.json
new file mode 100644
index 000000000000..fea1bdc2a0eb
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/ll_cache.json
@@ -0,0 +1,30 @@
+[
+    {
+        "ArchStdEvent": "LL_CACHE",
+        "PublicDescription": "Counts transactions that were returned from outside the core cluster. This event counts transactions for external last level cache when the system register IMP_CPUECTLR_EL1.EXTLLC bit is set, otherwise it counts transactions for L3 cache if L2 and L3 caches are present, or for the L2 cache if no L3 is present. Counts the same as LL_CACHE_RD on this CPU."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_RD",
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts when the system register IMP_CPUECTLR_EL1.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_MISS_RD",
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts when the system register IMP_CPUECTLR_EL1.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_HWPRF",
+        "PublicDescription": "The counter counts each access counted by LL_CACHE that is due to a hardware prefetch.\n\nThe hardware prefetch is generated by a hardware prefetcher at the Last level cache."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_PRF",
+        "PublicDescription": "The counter counts each fetch counted by either LL_CACHE_HWPRF or LL_CACHE_PRFM."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_RW",
+        "PublicDescription": "Counts read and write  transactions that were returned from outside the core cluster."
+    },
+    {
+        "ArchStdEvent": "LL_CACHE_PRFM",
+        "PublicDescription": "The counter counts each access counted by LL_CACHE that is due to a preload or prefetch instruction.\n\nThis includes accesses to the Last level cache due to a refill of another cache caused by a preload or prefetch instruction."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/memory.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/memory.json
new file mode 100644
index 000000000000..0888def0d876
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/memory.json
@@ -0,0 +1,70 @@
+[
+    {
+        "ArchStdEvent": "MEM_ACCESS",
+        "PublicDescription": "Counts memory accesses issued by the CPU load store unit, where those accesses are issued due to load or store operations. This event counts memory accesses no matter whether the data is received from any level of cache hierarchy or external memory. If memory accesses are broken up into smaller transactions than what were specified in the load or store instructions, then the event counts those smaller memory transactions."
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
+        "ArchStdEvent": "REMOTE_ACCESS_RD",
+        "PublicDescription": "Counts read accesses to another chip, which is implemented as a different CMN mesh in the system. If the CHI bus response back to the core indicates that the data source is from another chip (mesh), then the counter is updated. If no data is returned, even if the system snoops another chip/mesh, then the counter is not updated."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_RD",
+        "PublicDescription": "Counts memory accesses issued by the CPU due to load operations. The event counts any memory load access, no matter whether the data is received from any level of cache hierarchy or external memory. The event also counts atomic load operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_WR",
+        "PublicDescription": "Counts memory accesses issued by the CPU due to store operations. The event counts any memory store access, no matter whether the data is located in any level of cache or external memory. The event also counts atomic load and store operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions."
+    },
+    {
+        "ArchStdEvent": "LDST_ALIGN_LAT",
+        "PublicDescription": "Counts the number of memory read and write accesses in a cycle that incurred additional latency, due to the alignment of the address and the size of data being accessed, which results in store crossing a single cache line."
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
+        "PublicDescription": "Counts the number of memory read and write accesses in a cycle that that are tag checked by the Memory Tagging Extension (MTE)."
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
+        "PublicDescription": "Counts instruction memory accesses in a given cycle."
+    },
+    {
+        "ArchStdEvent": "MEM_ACCESS_RW",
+        "PublicDescription": "Counts memory accesses issued by the CPU due to load and store operations."
+    },
+    {
+        "ArchStdEvent": "INST_FETCH_RD",
+        "PublicDescription": "Counts instruction memory accesses in a given cycle that are not prefetches."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/metrics.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/metrics.json
new file mode 100644
index 000000000000..b6e402dcfa35
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/metrics.json
@@ -0,0 +1,821 @@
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
+        "MetricName": "backend_busy_ls_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_BUSY_LS / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory system issue queues being full to accept operations for execution.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_busy_vpu_arb_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_BUSY_VPU_ARB / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to VPU arbitration preventing the VPU from accepting operations for execution.",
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
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the SME2 unit is busy\ndue to other reasons.",
+        "MetricGroup": "Topdown_CME",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cme_busy_arb_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY_CME_ARB / STALL_BACKEND_BUSY_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend because an SME2 unit is busy. The\ninstruction cannot be sent to the SME2 unit because it is waiting for arbitration.",
+        "MetricGroup": "Topdown_CME",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_cme_cpu_bound",
+        "MetricExpr": "STALL_BACKEND_BUSY_CME_CPUBOUND / STALL_BACKEND_BUSY_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the SME2 unit of the backend due to dependency\nto the other units of CPU for execution.",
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
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to the resource constraints to dispatch to the SME2 unit.",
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
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the SME2 unit is busy\nbecause a CPU barrier waits for SME2 load/store transaction completion.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME / STALL_BACKEND_MEMBOUND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend caused by\nload or store address hazards caused by SME2 unit memory execution dependency.\nSME2 unit and PE share the CPU memory subsystem and are synchronized via the LSRT block,\ncausing memory execution units in them to have dependencies on data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_hazard_cpu_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME_HZ_ON_CPU / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend\ndue to a SME2 LSRT hazard causing SME2 instructions to stall. SME2 unit and PE share the CPU memory subsystem and are\nsynchronized via the LSRT block, causing both the execution units to have dependencies\non data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cme_lsrt_full_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CME_LSRT_FULL / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the SME2 unit is busy\ndue to the LSRT being full. SME2 unit and PE share the CPU memory subsystem and are\nsynchronized via the LSRT block, causing both execution units to have dependencies\non data accesses.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_mem_cpu_hazard_cme_bound",
+        "MetricExpr": "STALL_BACKEND_MEM_CPU_HZ_ON_CME / STALL_BACKEND_MEM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend as the SME2 unit is busy\ndue to a SME2 LSRT hazard causing CPU instructions to stall. SME2 unit and PE share the CPU memory subsystem and are\nsynchronized via the LSRT block, causing both execution units to have dependencies\non data accesses.",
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
+        "MetricName": "backend_stall_interlock_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to instruction interlocks. A high rate of interlock stalls is likely an indication of sub-optimal instruction scheduling for an in-order core.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_stall_interlock_from_cme_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_FROM_CME / STALL_BACKEND_ILOCK * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when a CPU instruction\nis stalled on the SME2 unit due to a data hazard between the SME2 unit and the CPU,\nincluding predicate, flag and GPR updates.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of ilock cycles"
+    },
+    {
+        "MetricName": "backend_stall_interlock_from_cme_flags_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_FROM_CME_FLAGS / STALL_BACKEND_ILOCK_FROM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when a CPU instruction\nis stalled on the SME2 unit due to a data hazard between the SME2 unit and the CPU, where at least\none instruction is waiting for flags produced by the CPU.",
+        "MetricGroup": "CME_Ilock_From_CME",
+        "ScaleUnit": "1percent of ilock cycles from cme"
+    },
+    {
+        "MetricName": "backend_stall_interlock_from_cme_gpr_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_FROM_CME_GPR / STALL_BACKEND_ILOCK_FROM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when a CPU instruction\nis stalled on the SME2 unit due to a data hazard between the SME2 unit and the CPU, where at least\none instruction is waiting for GPR produced by the CPU.",
+        "MetricGroup": "CME_Ilock_From_CME",
+        "ScaleUnit": "1percent of ilock cycles from cme"
+    },
+    {
+        "MetricName": "backend_stall_interlock_from_cme_predicate_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_FROM_CME_PRED / STALL_BACKEND_ILOCK_FROM_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when a CPU instruction\nis stalled on the SME2 unit due to a data hazard between the SME2 unit and the CPU, where at least\none instruction is waiting for predicate produced by the CPU.",
+        "MetricGroup": "CME_Ilock_From_CME",
+        "ScaleUnit": "1percent of ilock cycles from cme"
+    },
+    {
+        "MetricName": "backend_stall_interlock_ls_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_ILOCK_LS / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of backend stalls due to an interlock, where the source of at least one interlock is a memory operation. Refer to `backend_mem_bound` and subsequent breakdown to check whether the interlock is likely affected by memory resources such as caches or TLBs, or is instead primarily affected by load-to-use latency.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_stall_interlock_ptr_chase_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_ILOCK_LS_INTO_AGU / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of backend stalls due to a pointer chase interlock - that is, the source of at least one interlock is a memory instruction, and the destination is the address of another memory instruction. Refer to `backend_mem_bound` and subsequent breakdown to check whether the interlock is likely affected by memory resources such as caches or TLBs, or is instead primarily affected by load-to-use latency.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "backend_stall_interlock_to_cme_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_TO_CME / STALL_BACKEND_ILOCK * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when the oldest SME2\ninstruction is stalled due to a data hazard between the SME2 unit and the CPU,\nincluding predicate, flag and GPR updates.",
+        "MetricGroup": "Topdown_Backend",
+        "ScaleUnit": "1percent of ilock cycles"
+    },
+    {
+        "MetricName": "backend_stall_interlock_to_cme_flags_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_TO_CME_FLAGS / STALL_BACKEND_ILOCK_TO_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when the oldest SME2\ninstruction is stalled due to a data hazard between the SME2 unit and the CPU, where at least\none instruction is waiting for flags produced by the CPU.",
+        "MetricGroup": "CME_Ilock_To_CME",
+        "ScaleUnit": "1percent of ilock cycles to cme"
+    },
+    {
+        "MetricName": "backend_stall_interlock_to_cme_gpr_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_TO_CME_GPR / STALL_BACKEND_ILOCK_TO_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when the oldest SME2\ninstruction is stalled due to a data hazard between the SME2 unit and the CPU, where at least\none instruction is waiting for GPR produced by the CPU.",
+        "MetricGroup": "CME_Ilock_To_CME",
+        "ScaleUnit": "1percent of ilock cycles to cme"
+    },
+    {
+        "MetricName": "backend_stall_interlock_to_cme_predicate_bound",
+        "MetricExpr": "STALL_BACKEND_ILOCK_TO_CME_PRED / STALL_BACKEND_ILOCK_TO_CME * 100",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend when the oldest SME2\ninstruction is stalled due to a data hazard between the SME2 unit and the CPU, where at least\none instruction is waiting for predicate bound produced by the CPU.",
+        "MetricGroup": "CME_Ilock_To_CME",
+        "ScaleUnit": "1percent of ilock cycles to cme"
+    },
+    {
+        "MetricName": "backend_stall_interlock_vpu_bound",
+        "MetricExpr": "IMP_STALL_BACKEND_ILOCK_VPU / STALL_BACKEND * 100",
+        "BriefDescription": "This metric is the percentage of backend stalls due to an interlock, where the source of at least one interlock is a VPU operation.",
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
+        "MetricExpr": "(1 - STALL_SLOT / (3 * CPU_CYCLES)) * (1 - OP_RETIRED / OP_SPEC) * 100 + STALL_FRONTEND_FLUSH / CPU_CYCLES * 100"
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
+        "MetricExpr": "(BR_IMMED_SPEC + BR_INDIRECT_SPEC) / INST_SPEC * 100",
+        "BriefDescription": "This metric measures branch operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "branch_return_ratio",
+        "MetricExpr": "BR_RETURN_RETIRED / BR_RETIRED",
+        "BriefDescription": "This metric measures the ratio of branches retired that are function returns to the total number of branches architecturally executed.",
+        "MetricGroup": "Branch_Effectiveness",
+        "ScaleUnit": "1per branch"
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
+        "BriefDescription": "This metric is measures the ratio of cycles where the CPU had an SME2 unit allocated to it,\nsuch that the SME and Streaming SVE state of the CPU is held in that SME2\nto the total number of CPU cycles.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    },
+    {
+        "MetricName": "cme_arb_pending_ratio",
+        "MetricExpr": "CYCLES_ARB_PENDING_CME / CPU_CYCLES * 100",
+        "BriefDescription": "This metric is measures the ratio of cycles where the CPU is in arbitration while attempting\nto access an SME2 unit to the total number of CPU cycles.",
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
+        "BriefDescription": "This metric measures the average depth of the Instruction TLB walks for a data TLB refill",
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
+        "ArchStdEvent": "frontend_bound",
+        "MetricExpr": "(STALL_SLOT_FRONTEND / (3 * CPU_CYCLES) - STALL_FRONTEND_FLUSH / CPU_CYCLES) * 100"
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
+        "MetricName": "itlb_mpki",
+        "MetricExpr": "ITLB_WALK / INST_RETIRED * 1000",
+        "BriefDescription": "This metric measures the number of instruction TLB Walks per thousand instructions executed.",
+        "MetricGroup": "MPKI;ITLB_Effectiveness",
+        "ScaleUnit": "1MPKI"
+    },
+    {
+        "MetricName": "itlb_walk_average_depth",
+        "MetricExpr": "ITLB_STEP / ITLB_WALK",
+        "BriefDescription": "This metric measures the average depth of the Instruction TLB walks for an instruction TLB refill",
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
+        "MetricName": "l1d_cache_miss_ratio",
+        "MetricExpr": "(L1D_CACHE_REFILL_RD + L1D_CACHE_REFILL_WR) / L1D_CACHE_RW",
+        "BriefDescription": "This metric measures the ratio of level 1 data cache accesses missed to the total number of level 1 data cache accesses. This gives an indication of the effectiveness of the level 1 data cache.",
+        "MetricGroup": "Miss_Ratio;L1D_Cache_Effectiveness",
+        "ScaleUnit": "100percent of cache accesses"
+    },
+    {
+        "MetricName": "l1d_cache_mpki",
+        "MetricExpr": "(L1D_CACHE_REFILL_RD + L1D_CACHE_REFILL_WR) / INST_RETIRED * 1000",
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
+        "MetricExpr": "(L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF) / L2D_CACHE_REFILL_HWPRF",
+        "BriefDescription": "This metric measures L2D cache prefetcher accuracy excluding L1 hardware prefetch requests",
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
+        "MetricName": "l2_prefetcher_timeliness_l1hwprf_exclusive",
+        "MetricExpr": "L2D_CACHE_HIT_RW_FHWPRF / (L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF)",
+        "BriefDescription": "This metric measures L2D cache prefetcher timeliness excluding L1 hardware prefetch requests",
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
+        "MetricName": "l2d_cache_miss_ratio",
+        "MetricExpr": "(L2D_CACHE_REFILL_RD + L2D_CACHE_REFILL_WR) / L2D_CACHE_RW",
+        "BriefDescription": "This metric measures the ratio of level 2 cache data accesses missed to the total number of level 2 cache data accesses. This gives an indication of the effectiveness of data accesses in the level 2 cache, which is a unified cache that stores both data and instruction. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "Miss_Ratio;L2D_Cache_Effectiveness",
+        "ScaleUnit": "1per cache access"
+    },
+    {
+        "MetricName": "l2d_cache_mpki",
+        "MetricExpr": "(L2D_CACHE_REFILL_RD + L2D_CACHE_REFILL_WR) / INST_RETIRED * 1000",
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
+        "MetricExpr": "L3D_CACHE_REFILL_RD / L3D_CACHE_RD",
+        "BriefDescription": "This metric measures the ratio of level 3 cache accesses missed to the total number of level 3 cache accesses. This gives an indication of the effectiveness of the level 3 cache, which is a unified cache that stores both data and instruction. Note that cache accesses in this cache are either data memory access or instruction fetch as this is a unified cache.",
+        "MetricGroup": "Miss_Ratio;L3_Cache_Effectiveness",
+        "ScaleUnit": "1per cache access"
+    },
+    {
+        "MetricName": "l3_cache_mpki",
+        "MetricExpr": "L3D_CACHE_REFILL_RD / INST_RETIRED * 1000",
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
+        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS",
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
+        "BriefDescription": "This metric is measures the ratio of cycles when PSTATE.SM was enabled\nto the total number of CPU cycles.",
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
+        "MetricName": "system_l3_cache_hit_ratio",
+        "MetricExpr": "L3D_CACHE_HIT_RD / (L2D_CACHE_REFILL_RD + L2I_CACHE_REFILL)",
+        "BriefDescription": "This metric measures the ratio of system L3 cache hits to the total memory accesses that missed\nin the private L2 cache of the core. This metric indicates that the workload is memory bound obtaining data from L3 cache.",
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
+        "MetricName": "za_active_cycles_ratio",
+        "MetricExpr": "ZA_ACTIVE / CPU_CYCLES * 100",
+        "BriefDescription": "This metric is measures the ratio of cycles when PSTATE.ZA was enabled\nto the total number of CPU cycles.",
+        "MetricGroup": "Cycle_Accounting",
+        "ScaleUnit": "1percent of cycles"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/non_pmu.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/non_pmu.json
new file mode 100644
index 000000000000..71b4c7700750
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/non_pmu.json
@@ -0,0 +1,10 @@
+[
+    {
+        "ArchStdEvent": "TRB_WRAP",
+        "PublicDescription": "This event is generated each time the current write pointer is wrapped to the base pointer."
+    },
+    {
+        "ArchStdEvent": "TRB_TRIG",
+        "PublicDescription": "This event is generated when a Trace Buffer Extension Trigger Event occurs."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/retired.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/retired.json
new file mode 100644
index 000000000000..4a5a105be3c4
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/retired.json
@@ -0,0 +1,178 @@
+[
+    {
+        "ArchStdEvent": "SW_INCR",
+        "PublicDescription": "Counts software writes to the PMSWINC_EL0 (software PMU increment) register. The PMSWINC_EL0 register is a manually updated counter for use by application software.\n\nThis event could be used to measure any user program event, such as accesses to a particular data structure (by writing to the PMSWINC_EL0 register each time the data structure is accessed).\n\nTo use the PMSWINC_EL0 register and event, developers must insert instructions that write to the PMSWINC_EL0 register into the source code.\n\nSince the SW_INCR event records writes to the PMSWINC_EL0 register, there is no need to do a read/increment/write sequence to the PMSWINC_EL0 register."
+    },
+    {
+        "ArchStdEvent": "LD_RETIRED",
+        "PublicDescription": "Counts load instructions that have been architecturally executed."
+    },
+    {
+        "ArchStdEvent": "ST_RETIRED",
+        "PublicDescription": "Counts store operations that have been architecturally executed."
+    },
+    {
+        "ArchStdEvent": "INST_RETIRED",
+        "PublicDescription": "Counts instructions that have been architecturally executed."
+    },
+    {
+        "ArchStdEvent": "CID_WRITE_RETIRED",
+        "PublicDescription": "Counts architecturally executed writes to the CONTEXTIDR register, which usually contain the kernel PID and can be output with hardware trace."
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
+        "PublicDescription": "Counts architecturally executed procedure returns, both correctly predicted as well as mispredicted."
+    },
+    {
+        "ArchStdEvent": "TTBR_WRITE_RETIRED",
+        "PublicDescription": "Counts architectural writes to TTBR0/1_EL1. If virtualization host extensions are enabled (by setting the HCR_EL2.E2H bit to 1), then accesses to TTBR0/1_EL1 that are redirected to TTBR0/1_EL2, or accesses to TTBR0/1_EL12, are counted. TTBRn registers are typically updated when the kernel is swapping user-space threads or applications."
+    },
+    {
+        "ArchStdEvent": "BR_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches, whether the branch is taken or not. Instructions that explicitly write to the PC are also counted."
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
+        "ArchStdEvent": "SIMD_INST_RETIRED",
+        "PublicDescription": "Counts executed operations that are SIMD or SVE vector operations or Advanced SIMD non-scalar operations."
+    },
+    {
+        "ArchStdEvent": "BR_SKIP_RETIRED",
+        "PublicDescription": "Counts architecturally executed branches that were not taken."
+    },
+    {
+        "ArchStdEvent": "BR_IMMED_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed immediate branches that were conditional and taken."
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
+    },
+    {
+        "ArchStdEvent": "BR_COND_TAKEN_RETIRED",
+        "PublicDescription": "Counts architecturally executed conditional branch instructions that were taken."
+    },
+    {
+        "ArchStdEvent": "BR_HINT_COND_RETIRED",
+        "PublicDescription": "Counts architecturally executed hinted conditional branches."
+    },
+    {
+        "ArchStdEvent": "BR_HINT_COND_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed hinted conditional branches that were correctly predicted."
+    },
+    {
+        "ArchStdEvent": "BR_HINT_COND_MIS_PRED_RETIRED",
+        "PublicDescription": "Counts architecturally executed hinted conditional branches that were mispredicted and caused a pipeline flush."
+    },
+    {
+        "ArchStdEvent": "UOP_RETIRED",
+        "PublicDescription": "Counts micro-operations executed."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/spe.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/spe.json
new file mode 100644
index 000000000000..ca0217fa4681
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/spe.json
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
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/spec_operation.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/spec_operation.json
new file mode 100644
index 000000000000..a3432d90321b
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/spec_operation.json
@@ -0,0 +1,208 @@
+[
+    {
+        "ArchStdEvent": "BR_MIS_PRED",
+        "PublicDescription": "Counts branches which are speculatively executed and mispredicted."
+    },
+    {
+        "ArchStdEvent": "BR_PRED",
+        "PublicDescription": "Counts speculatively executed predictable branches."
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
+        "PublicDescription": "Counts unaligned memory read operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. The event does not count preload operations (PLD, PLI)."
+    },
+    {
+        "ArchStdEvent": "UNALIGNED_ST_SPEC",
+        "PublicDescription": "Counts unaligned memory write operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses."
+    },
+    {
+        "ArchStdEvent": "UNALIGNED_LDST_SPEC",
+        "PublicDescription": "Counts unaligned memory operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses."
+    },
+    {
+        "ArchStdEvent": "LDREX_SPEC",
+        "PublicDescription": "Counts Load-Exclusive operations that have been speculatively executed."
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
+        "PublicDescription": "Counts store-exclusive operations that have been speculatively executed."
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
+        "PublicDescription": "Counts load and store operations that have been speculatively executed. Operations that perform a load and a store operation are counted only once"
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
+        "PublicDescription": "Counts immediate branch operations which are speculatively executed."
+    },
+    {
+        "ArchStdEvent": "BR_RETURN_SPEC",
+        "PublicDescription": "Counts procedure return operations (RET) which are speculatively executed."
+    },
+    {
+        "ArchStdEvent": "BR_INDIRECT_SPEC",
+        "PublicDescription": "Counts indirect branch operations including procedure returns, which are speculatively executed. This includes operations that force a software change of the PC, other than exception-generating operations.  For example: BR Xn, RET"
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
+        "PublicDescription": "Counts CDSB operations that are speculatively issued to the Load/Store unit in the CPU. This event does not count implied barriers from load acquire/store release operations."
+    },
+    {
+        "ArchStdEvent": "RC_LD_SPEC",
+        "PublicDescription": "Counts any load acquire operations that are speculatively executed. For example: LDAR, LDARH, LDARB"
+    },
+    {
+        "ArchStdEvent": "RC_ST_SPEC",
+        "PublicDescription": "Counts any store release operations that are speculatively executed. For example: STLR, STLRH, STLRB'"
+    },
+    {
+        "PublicDescription": "The counter counts each operation counted by OP_ISSUE that was issued to a streaming mode\ncompute unit.\n\nThe definition of which operations are issued to an SME2 unit is IMPLEMENTATION DEFINED.\nThe maximum value by which the counter could increment by in a single cycle is IMPLEMENTATION\nDEFINED.",
+        "EventCode": "0x3218",
+        "EventName": "OP_CME_ISSUE",
+        "BriefDescription": "SME operation issued"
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
+        "ArchStdEvent": "CAS_NEAR_FAIL",
+        "PublicDescription": "This event counts compare and swap instructions that executed locally to the PE and did not update the location accessed."
+    },
+    {
+        "ArchStdEvent": "CAS_NEAR_PASS",
+        "PublicDescription": "This event counts compare and swap instructions that executed locally to the PE and updated the location accessed."
+    },
+    {
+        "ArchStdEvent": "CAS_NEAR_SPEC",
+        "PublicDescription": "This event counts compare and swap instructions that executed locally to the PE."
+    },
+    {
+        "ArchStdEvent": "CAS_FAR_SPEC",
+        "PublicDescription": "This event counts compare and swap instructions that did not execute locally to the PE."
+    },
+    {
+        "ArchStdEvent": "CAS_SPEC",
+        "PublicDescription": "This event counts the total compare and swap instructions that were executed."
+    },
+    {
+        "ArchStdEvent": "LSE_LD_SPEC",
+        "PublicDescription": "This event counts the total atomic memory instructions that return a value that were speculatively executed."
+    },
+    {
+        "ArchStdEvent": "LSE_ST_SPEC",
+        "PublicDescription": "This event counts the total atomic memory instructions that do not return a value that were speculatively executed."
+    },
+    {
+        "ArchStdEvent": "LSE_LDST_SPEC",
+        "PublicDescription": "This event counts the total atomic memory instructions that were speculatively executed."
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
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/stall.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/stall.json
new file mode 100644
index 000000000000..c00cadec8762
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/stall.json
@@ -0,0 +1,244 @@
+[
+    {
+        "ArchStdEvent": "STALL_FRONTEND",
+        "PublicDescription": "Counts cycles when frontend could not send any micro-operations to the dispatch logic because of frontend resource stalls caused by fetch memory latency or branch prediction flow stalls. All the frontend slots were empty during the cycle when this event counts."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND",
+        "PublicDescription": "Counts cycles whenever the dispatch logic is unable to send any micro-operations to the backend of the pipeline because of backend resource constraints. Backend resource constraints can include issue stage fullness, execution stage fullness, or other internal pipeline resource fullness. All the backend slots were empty during the cycle when this event counts."
+    },
+    {
+        "ArchStdEvent": "STALL",
+        "PublicDescription": "Counts cycles when no operations are sent to the dispatch unit from the frontend or from the dispatch unit to the backend for any reason (either frontend or backend stall)."
+    },
+    {
+        "ArchStdEvent": "STALL_SLOT_BACKEND",
+        "PublicDescription": "Counts slots per cycle in which an operation is available to the dispatch unit, but the operation is not sent from the dispatch unit to the backend due to backend resource constraints."
+    },
+    {
+        "ArchStdEvent": "STALL_SLOT_FRONTEND",
+        "PublicDescription": "Counts slots per cycle in which no operations are sent to the dispatch logic from the frontend due to frontend resource constraints."
+    },
+    {
+        "ArchStdEvent": "STALL_SLOT",
+        "PublicDescription": "Counts slots per cycle in which no operations are sent to the dispatch logic from the frontend or from the dispatch logic to the backend for any reason (either frontend or backend stall)."
+    },
+    {
+        "PublicDescription": "Counts slots per cycle in which an operation is available to the dispatch unit, and the operation could not be sent to the backend due to an interlock between it and other operations in other slots in the dispatch unit.",
+        "EventCode": "0xEE",
+        "EventName": "IMP_STALL_SLOT_BACKEND_ILOCK",
+        "BriefDescription": "Backend slot stall, input dependency"
+    },
+    {
+        "PublicDescription": "Counts cycles when the backend is stalled because of an instruction interlock, and the source of at least one interlock is a vector or floating point instruction.",
+        "EventCode": "0xE6",
+        "EventName": "IMP_STALL_BACKEND_ILOCK_VPU",
+        "BriefDescription": "Backend stall, input dependency from VPU instruction"
+    },
+    {
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations because of a lack of arbitration to the shared vector/FP unit (VPU).",
+        "EventCode": "0xEF",
+        "EventName": "IMP_STALL_BACKEND_BUSY_VPU_ARB",
+        "BriefDescription": "Backend stall, busy VPU arbitration"
+    },
+    {
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations because of a lack of load-store (LS) execution resources. Refer to STALL_BACKEND_MEMBOUND to check whether the lack of resources is likely affected by memory resources such as caches or TLB. Refer to UNALIGNED_LDST_SPEC/LDST_SPEC to check whether the lack of resources is linked to load or store alignment.",
+        "EventCode": "0xF1",
+        "EventName": "IMP_STALL_BACKEND_BUSY_LS",
+        "BriefDescription": "Backend stall, busy LS unit"
+    },
+    {
+        "PublicDescription": "Counts cycles when the backend is stalled because of an instruction interlock, and the source of at least one interlock is a memory instruction. Refer to STALL_BACKEND_MEMBOUND to check whether the interlock is likely affected by memory resources such as caches or TLBs, or is instead primarily affected by load-to-use latency.",
+        "EventCode": "0xF2",
+        "EventName": "IMP_STALL_BACKEND_ILOCK_LS",
+        "BriefDescription": "Backend stall, input dependency from memory instruction"
+    },
+    {
+        "PublicDescription": "Counts cycles when the backend is stalled because of an instruction interlock, the source of at least one interlock is a memory instruction, and the destination is the address of another memory instruction. Refer to STALL_BACKEND_MEMBOUND to check whether the interlock is likely affected by primarily memory resources such as caches or TLBs, or is instead primarily affected by load-to-use latency.",
+        "EventCode": "0xF3",
+        "EventName": "IMP_STALL_BACKEND_ILOCK_LS_INTO_AGU",
+        "BriefDescription": "Backend stall, memory instruction input dependency from memory instruction (pointer chase)"
+    },
+    {
+        "PublicDescription": "Counts slots per cycle in which an operation is available to the dispatch unit, and the operation could not be sent to the backend due to port contention between multiple operations in the dispatch unit.",
+        "EventCode": "0xF4",
+        "EventName": "IMP_STALL_SLOT_BACKEND_PORT_CONTENTION",
+        "BriefDescription": "Backend slot stall, port contention"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by STALL_BACKEND_CPUBOUND when the PEs backend was stalled\ndue SME instructions not able to progress, typically:\n\n- When waiting for SME2 unit arbitration\n- Because of SME2 unit backpressure\n- Because instructions cannot be sent to the SME2 unit due to dependencies, commit, etc.",
+        "EventCode": "0x3200",
+        "EventName": "STALL_BACKEND_BUSY_CME",
+        "BriefDescription": "Backend stall cycles, SME2 unit busy"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_BUSY_CME when the SME2 unit\ncauses backpressure and does not accept instructions.\n\nNotes:\n\n- This event counts independently of oldest instruction being ready to be sent\n  to the SME2 unit\n- This event does not count when the CPU is waiting for arbitration, and\n  STALL_BACKEND_BUSY_CME_ARB is counting.",
+        "EventCode": "0x3201",
+        "EventName": "STALL_BACKEND_BUSY_CMEBOUND",
+        "BriefDescription": "Backend stall cycles, SME2 unit backpressure"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_BUSY_CME when oldest SME\ninstruction cannot be sent because it is waiting for arbitration.",
+        "EventCode": "0x3202",
+        "EventName": "STALL_BACKEND_BUSY_CME_ARB",
+        "BriefDescription": "Backend stall cycles, SME2 unit arbitration"
+    },
+    {
+        "PublicDescription": "The counter counts each PE cycle counted by STALL_BACKEND_BUSY_CME when not\ncounted by STALL_BACKEND_BUSY_CME_BOUND or STALL_BACKEND_BUSY_CME_ARB.\n\nThis can typically be due to:\n\n- Instruction waiting for commit point being reached\n- A register dependency prevents the SSVE oldest instruction to be sent\n- A control packet needs to be sent",
+        "EventCode": "0x3203",
+        "EventName": "STALL_BACKEND_BUSY_CME_CPUBOUND",
+        "BriefDescription": "Backend stall cycles, SME2 unit stalled by CPU"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK when a CPU instruction\nwaits for a register update from the SME2 unit, including predicate, flags and GPR\nupdates.",
+        "EventCode": "0x3204",
+        "EventName": "STALL_BACKEND_ILOCK_FROM_CME",
+        "BriefDescription": "Backend stall, input dependency from SME2 unit"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK_FROM_CME when dependency is on\na GPR register.",
+        "EventCode": "0x3205",
+        "EventName": "STALL_BACKEND_ILOCK_FROM_CME_GPR",
+        "BriefDescription": "Backend stall, input dependency from SME2 unit general purpose register"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK_FROM_CME when dependency is on\na Predicate register.",
+        "EventCode": "0x3206",
+        "EventName": "STALL_BACKEND_ILOCK_FROM_CME_PRED",
+        "BriefDescription": "Backend stall, input dependency from SME2 unit predicate register"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK_FROM_CME when dependency is on\nflags register.",
+        "EventCode": "0x3207",
+        "EventName": "STALL_BACKEND_ILOCK_FROM_CME_FLAGS",
+        "BriefDescription": "Backend stall, input dependency from SME2 unit flag register"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK when oldest SME instruction\nis busy due to a data hazard between the SME2 unit and the CPU, including predicate updates and GPR\nupdates.",
+        "EventCode": "0x3208",
+        "EventName": "STALL_BACKEND_ILOCK_TO_CME",
+        "BriefDescription": "Backend stall, SME2 unit input dependency from CPU"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK_TO_CME when oldest\nSME instruction is busy due to a GPR dependency.",
+        "EventCode": "0x3209",
+        "EventName": "STALL_BACKEND_ILOCK_TO_CME_GPR",
+        "BriefDescription": "Backend stall, SME2 unit input dependency from CPU on general purpose register"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK_TO_CME when operations\nwhen oldest SME instruction is busy due to a predicate register dependency.",
+        "EventCode": "0x320A",
+        "EventName": "STALL_BACKEND_ILOCK_TO_CME_PRED",
+        "BriefDescription": "Backend stall, SME2 unit input dependency from CPU predicate register"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_ILOCK_TO_CME when operations\nwhen oldest SME instruction is busy due to flags dependency.",
+        "EventCode": "0x320B",
+        "EventName": "STALL_BACKEND_ILOCK_TO_CME_FLAGS",
+        "BriefDescription": "Backend stall, SME2 unit input dependency from CPU on flags"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one Streaming SVE instruction is waiting for an entry being freed to be\nallocated into the LSRT.",
+        "EventCode": "0x320C",
+        "EventName": "STALL_BACKEND_MEM_CME_LSRT_FULL",
+        "BriefDescription": "Backend stall cycles, SME2 unit stalled on LSRT full"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when a barrier instruction\nis executed and waits for completions from SME load/store transactions.\n\nThis includes effect due to store-release or load-acquire semantic.",
+        "EventCode": "0x320D",
+        "EventName": "STALL_BACKEND_MEM_CME_BARRIER",
+        "BriefDescription": "Backend stall cycles, barrier stalled by SME2 unit"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one Streaming SVE load/store instruction is waiting for resolution from an address\nhazard. This could be used to detect cases for which the CPU and SME unit are making\noverlapping accesses, that is, both are accessing the same location, and the SME unit\ncannot accept the operation to preserve the ordering of memory effects for the location\nrequired by the architecture.",
+        "EventCode": "0x320E",
+        "EventName": "STALL_BACKEND_MEM_CME_HZ_ON_CPU",
+        "BriefDescription": "Backend stall cycles, SME2 unit stalled by CPU memory hazard"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one CPU load/store instruction is waiting for resolution from an address\nhazard. This could be used to detect cases for which the CPU and SME unit are making\noverlapping accesses, that is, both are accessing the same location, and the CPU\ncannot execute the operation to preserve the ordering of memory effects for the location\nrequired by the architecture.",
+        "EventCode": "0x320F",
+        "EventName": "STALL_BACKEND_MEM_CPU_HZ_ON_CME",
+        "BriefDescription": "Backend stall cycles, CPU stalled by SME2 unit memory hazard"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_MEMBOUND when\nat least one Streaming SVE instruction is waiting for an entry being freed to be\nallocated into the LSRT or an address hazard to be resolved.",
+        "EventCode": "0x3210",
+        "EventName": "STALL_BACKEND_MEM_CME",
+        "BriefDescription": "Backend stall cycles, SME2 unit stalled on memory hazard or LSRT full"
+    },
+    {
+        "PublicDescription": "The counter counts each CPU cycle counted by STALL_BACKEND_BUSY_CME_CPUBOUND while waiting for a GPR response from SME2 unit",
+        "EventCode": "0x3211",
+        "EventName": "STALL_BACKEND_BUSY_CME_GPR",
+        "BriefDescription": "Backend stall cycles, CPU waiting for SME2 unit general purpose register response"
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_MEM",
+        "PublicDescription": "Counts cycles when the backend is stalled, and there is a demand data miss in the last level core cache."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_MEMBOUND",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the dispatch logic stage due to resource constraints in the memory resources."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_L1I",
+        "PublicDescription": "Counts cycles when the frontend is stalled because there is an instruction fetch request pending in the L1 instruction cache."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_MEM",
+        "PublicDescription": "Counts cycles when the frontend is stalled because there is an instruction fetch request pending in the last level core cache."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_TLB",
+        "PublicDescription": "Counts when the frontend is stalled on any TLB misses being handled. This event also counts the TLB accesses made by hardware prefetches."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_CPUBOUND",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the dispatch stage due to resource constraints in the CPU resources excluding memory resources."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_FLOW",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the dispatch stage due to resource constraints in the branch prediction unit."
+    },
+    {
+        "ArchStdEvent": "STALL_FRONTEND_FLUSH",
+        "PublicDescription": "Counts cycles when the frontend could not send any micro-operations to the dispatch stage as the frontend is recovering from a machine flush or resteer. Example scenarios that cause a flush include branch mispredictions, taken exceptions, micro-architectural flush etc."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_MEMBOUND",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations primarily due to memory pressure."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_L1D",
+        "PublicDescription": "Counts cycles when the backend is stalled, and there is a demand data miss in the L1 data cache."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_TLB",
+        "PublicDescription": "Counts cycles when the backend is stalled on any demand TLB misses being handled."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_ST",
+        "PublicDescription": "Counts cycles when the backend is stalled, and a store cannot be sent to the store buffer."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_CPUBOUND",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations due to any resource constraints in the CPU."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_BUSY",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations because of a lack of specific structural resources required for execution."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_ILOCK",
+        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations because of an instruction interlock - that is, a dependency between instructions, such as a register dependency."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_ATOMIC",
+        "PublicDescription": "Counts cycles when the backend is stalled and an atomic operation is in progress."
+    },
+    {
+        "ArchStdEvent": "STALL_BACKEND_MEMCPYSET",
+        "PublicDescription": "The counter counts each cycle counted by STALL_BACKEND_MEMBOUND when the backend is\nprocessing an Memory Copy or Set instruction.\nThe Memory Copy instructions are CPY and CPYF. The Memory Set instructions are SET and SETG."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/sve.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/sve.json
new file mode 100644
index 000000000000..6ed70d5c0c96
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/sve.json
@@ -0,0 +1,96 @@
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
+        "BriefDescription": "Streaming SVE predicated operations Speculatively executed with no active or partially active predicates"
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
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/tlb.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/tlb.json
new file mode 100644
index 000000000000..f268e6ff4613
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/tlb.json
@@ -0,0 +1,122 @@
+[
+    {
+        "ArchStdEvent": "L1I_TLB_REFILL",
+        "PublicDescription": "Counts L1 instruction TLB refills from any Instruction fetch. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_REFILL",
+        "PublicDescription": "Counts L1 data TLB accesses that resulted in TLB refills. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an AT(address translation) instruction."
+    },
+    {
+        "ArchStdEvent": "L1D_TLB",
+        "PublicDescription": "Counts L1 data TLB accesses caused by any memory load or store operation. Note that load or store instructions can be broken up into multiple memory operations. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L1I_TLB",
+        "PublicDescription": "Counts L1 instruction TLB accesses, whether the access hits or misses in the TLB. This event counts both demand accesses and prefetch or preload generated accesses."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB_REFILL",
+        "PublicDescription": "Counts L2 TLB refills caused by memory operations from both data and instruction fetch, except for those caused by TLB maintenance operations and hardware prefetches."
+    },
+    {
+        "ArchStdEvent": "L2I_TLB_REFILL",
+        "PublicDescription": "Counts L2 TLB refills caused by instruction memory accesses except for those caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L2D_TLB",
+        "PublicDescription": "Counts L2 TLB accesses except those caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "L2I_TLB",
+        "PublicDescription": "Counts L2 TLB accesses caused by instruction memory access except for those caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK",
+        "PublicDescription": "Counts data memory translation table walks caused by a miss in the L2 TLB driven by a memory access. Note that partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK",
+        "PublicDescription": "Counts instruction memory translation table walks caused by a miss in the L2 TLB driven by a memory access. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_PERCYC",
+        "PublicDescription": "Counts number of DTLB translation table walks in progress in a cycle."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_PERCYC",
+        "PublicDescription": "Counts number of ITLB translation table walks in progress in a cycle."
+    },
+    {
+        "ArchStdEvent": "L1I_TLB_RD",
+        "PublicDescription": "Counts L1 instruction TLB demand accesses whether the access hits or misses in the TLB."
+    },
+    {
+        "ArchStdEvent": "L1I_TLB_PRFM",
+        "PublicDescription": "Counts L1 instruction TLB accesses generated by software preload or prefetch instructions. This event counts whether the access hits or misses in the TLB. This event does not count TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_HWUPD",
+        "PublicDescription": "Counts cycles during which there is a data translation table access that caused an update of the translation table."
+    },
+    {
+        "ArchStdEvent": "ITLB_HWUPD",
+        "PublicDescription": "Counts cycles during which there was an instruction translation table access that caused an update of the translation table."
+    },
+    {
+        "ArchStdEvent": "DTLB_STEP",
+        "PublicDescription": "Counts number of page table walks taken for a data translation table miss that caused a refill in the last level TLB."
+    },
+    {
+        "ArchStdEvent": "ITLB_STEP",
+        "PublicDescription": "Counts number of page table walks taken for an instruction translation table miss that caused a refill in the last level TLB."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_LARGE",
+        "PublicDescription": "Counts data memory accesses caused page translation table walks that yield a large page. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_LARGE",
+        "PublicDescription": "Counts instruction memory access caused page translation table walks that yields a large page. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_SMALL",
+        "PublicDescription": "Counts data memory access caused page translation table walks that yield a small page. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_SMALL",
+        "PublicDescription": "Counts instruction memory access caused translation table walks that yield a small page. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_RW",
+        "PublicDescription": "Counts demand data TLB accesses that resulted in at least one translation table walk. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_RD",
+        "PublicDescription": "Counts demand instruction TLB accesses that resulted in at least one translation table walk. Partial translations that also cause a table walk are counted. This event does not count table walks caused by TLB maintenance operations."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_BLOCK",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and yielding a block descriptor at level 1 or level 2 of the translation."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_BLOCK",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and yielding a block descriptor at level 1 or level 2 of the translation."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_PAGE",
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and yielding a page descriptor at level 1 or level 2 of the translation."
+    },
+    {
+        "ArchStdEvent": "ITLB_WALK_PAGE",
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and yielding a page descriptor at level 3 of the translation."
+    },
+    {
+        "ArchStdEvent": "DTLB_WALK_HWPRF",
+        "PublicDescription": "This event counts any access counted by DTLB_WALK that is due to a hardware prefetch"
+    },
+    {
+        "ArchStdEvent": "L1D_TLB_HWPRF",
+        "PublicDescription": "This event counts L1 data TLB accesses due to a hardware prefetch."
+    }
+]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/trcext.json b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/trcext.json
new file mode 100644
index 000000000000..aea5fc09201b
--- /dev/null
+++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/trcext.json
@@ -0,0 +1,34 @@
+[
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
diff --git a/tools/perf/pmu-events/arch/arm64/common-and-microarch.json b/tools/perf/pmu-events/arch/arm64/common-and-microarch.json
index c61d6c0ceb4f..168fb1c4fcbe 100644
--- a/tools/perf/pmu-events/arch/arm64/common-and-microarch.json
+++ b/tools/perf/pmu-events/arch/arm64/common-and-microarch.json
@@ -896,6 +896,16 @@
         "EventName": "SVE_INT_MULH64_SPEC",
         "BriefDescription": "Integer Operation speculatively executed, SVE 64\u00d764 multiply high part."
     },
+    {
+        "EventCode": "0x8056",
+        "EventName": "SVE_SPEC",
+        "BriefDescription": "Operation speculatively executed, SVE"
+    },
+    {
+        "EventCode": "0x8057",
+        "EventName": "ASE_SVE_SPEC",
+        "BriefDescription": "Operation speculatively executed, Advanced SIMD or SVE data processing"
+    },
     {
         "EventCode": "0x8058",
         "EventName": "NONFP_SPEC",
@@ -985,6 +995,11 @@
         "EventName": "SVE_PRED_PARTIAL_SPEC",
         "BriefDescription": "SVE predicated operations speculatively executed with partially active predicates"
     },
+    {
+        "EventCode": "0x8078",
+        "EventName": "SVE_UNPRED_SPEC",
+        "BriefDescription": "Operation speculatively executed, SVE unpredicated"
+    },
     {
         "PublicDescription": "SVE predicated operations with empty or partially active predicates",
         "EventCode": "0x8079",
@@ -1013,6 +1028,26 @@
         "EventName": "SVE_MOVPRFX_U_SPEC",
         "BriefDescription": "SVE MOVPRFX unfused Operations speculatively executed."
     },
+    {
+        "EventCode": "0x8080",
+        "EventName": "SVE_LDST_SPEC",
+        "BriefDescription": "Operation speculatively executed, SVE load, store, or prefetch"
+    },
+    {
+        "EventCode": "0x8081",
+        "EventName": "SVE_LD_SPEC",
+        "BriefDescription": "Operation speculatively executed, SVE load"
+    },
+    {
+        "EventCode": "0x8082",
+        "EventName": "SVE_ST_SPEC",
+        "BriefDescription": "Operation speculatively executed, SVE store"
+    },
+    {
+        "EventCode": "0x8083",
+        "EventName": "SVE_PRF_SPEC",
+        "BriefDescription": "Operation speculatively executed, SVE prefetch"
+    },
     {
         "PublicDescription": "Advanced SIMD and SVE load Operations speculatively executed.",
         "EventCode": "0x8085",
@@ -1227,6 +1262,11 @@
         "EventName": "ASE_SVE_INT_MMLA_SPEC",
         "BriefDescription": "Integer Operation speculatively executed, Advanced SIMD or SVE matrix multiply."
     },
+    {
+        "EventCode": "0x8107",
+        "EventName": "BR_SKIP_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, not taken"
+    },
     {
         "EventCode": "0x8108",
         "EventName": "BR_IMMED_TAKEN_RETIRED",
@@ -1327,6 +1367,11 @@
         "EventName": "INST_FETCH",
         "BriefDescription": "Instruction memory access"
     },
+    {
+        "EventCode": "0x8125",
+        "EventName": "BUS_REQ_RD_PERCYC",
+        "BriefDescription": "Bus read transactions in progress"
+    },
     {
         "EventCode": "0x8128",
         "EventName": "DTLB_WALK_PERCYC",
@@ -1502,6 +1547,11 @@
         "EventName": "L2D_CACHE_PRFM",
         "BriefDescription": "Level 2 data cache software preload"
     },
+    {
+        "EventCode": "0x814B",
+        "EventName": "L2I_CACHE_PRFM",
+        "BriefDescription": "Level 2 instruction cache software preload"
+    },
     {
         "EventCode": "0x814C",
         "EventName": "L2D_CACHE_MISS",
@@ -1547,6 +1597,11 @@
         "EventName": "L3D_CACHE_HWPRF",
         "BriefDescription": "Level 3 data cache hardware prefetch."
     },
+    {
+        "EventCode": "0x8157",
+        "EventName": "LL_CACHE_HWPRF",
+        "BriefDescription": "Last level cache hardware prefetch"
+    },
     {
         "EventCode": "0x8158",
         "EventName": "STALL_FRONTEND_MEMBOUND",
@@ -1647,6 +1702,11 @@
         "EventName": "STALL_BACKEND_MEMCPYSET",
         "BriefDescription": "Backend stall cycles, Memory Copy or Set operation."
     },
+    {
+        "EventCode": "0x8170",
+        "EventName": "CAS_NEAR_FAIL",
+        "BriefDescription": "Atomic memory Operation speculatively executed, Compare and Swap fail"
+    },
     {
         "EventCode": "0x8171",
         "EventName": "CAS_NEAR_PASS",
@@ -1662,6 +1722,91 @@
         "EventName": "CAS_FAR_SPEC",
         "BriefDescription": "Atomic memory Operation speculatively executed, Compare and Swap far"
     },
+    {
+        "EventCode": "0x8174",
+        "EventName": "CAS_SPEC",
+        "BriefDescription": "Atomic memory Operation speculatively executed, Compare and Swap"
+    },
+    {
+        "EventCode": "0x8175",
+        "EventName": "LSE_LD_SPEC",
+        "BriefDescription": "Atomic memory Operation speculatively executed, load"
+    },
+    {
+        "EventCode": "0x8176",
+        "EventName": "LSE_ST_SPEC",
+        "BriefDescription": "Atomic memory Operation speculatively executed, store"
+    },
+    {
+        "EventCode": "0x8177",
+        "EventName": "LSE_LDST_SPEC",
+        "BriefDescription": "Atomic memory Operation speculatively executed, load or store"
+    },
+    {
+        "EventCode": "0x8179",
+        "EventName": "BRNL_INDNR_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, indirect branch without link excluding procedure return, taken"
+    },
+    {
+        "EventCode": "0x817A",
+        "EventName": "BL_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, branch with link, taken"
+    },
+    {
+        "EventCode": "0x817B",
+        "EventName": "BRNL_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, branch without link, taken"
+    },
+    {
+        "EventCode": "0x817C",
+        "EventName": "BL_IND_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, indirect branch with link, taken"
+    },
+    {
+        "EventCode": "0x817D",
+        "EventName": "BRNL_IND_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, indirect branch without link, taken"
+    },
+    {
+        "EventCode": "0x817E",
+        "EventName": "BL_IMMED_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, direct branch with link, taken"
+    },
+    {
+        "EventCode": "0x817F",
+        "EventName": "BRNL_IMMED_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, direct branch without link, taken"
+    },
+    {
+        "EventCode": "0x8180",
+        "EventName": "BR_UNCOND_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, unconditional branch"
+    },
+    {
+        "EventCode": "0x8181",
+        "EventName": "BR_COND_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, conditional branch"
+    },
+    {
+        "EventCode": "0x8182",
+        "EventName": "BR_COND_TAKEN_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, conditional branch, taken"
+    },
+    {
+        "EventCode": "0x8183",
+        "EventName": "BR_HINT_COND_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, hinted conditional."
+    },
+    {
+        "EventCode": "0x8184",
+        "EventName": "BR_HINT_COND_PRED_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, predicted hinted conditional."
+    },
+    {
+        "EventCode": "0x8185",
+        "EventName": "BR_HINT_COND_MIS_PRED_RETIRED",
+        "BriefDescription": "Branch instruction architecturally executed, mispredicted hinted conditional"
+    },
     {
         "EventCode": "0x8186",
         "EventName": "UOP_RETIRED",
@@ -1687,6 +1832,96 @@
         "EventName": "ITLB_WALK_PAGE",
         "BriefDescription": "Instruction TLB page translation table walk."
     },
+    {
+        "EventCode": "0x818D",
+        "EventName": "BUS_REQ_RD",
+        "BriefDescription": "Bus request, read"
+    },
+    {
+        "EventCode": "0x818E",
+        "EventName": "BUS_REQ_WR",
+        "BriefDescription": "Bus request, write"
+    },
+    {
+        "EventCode": "0x818F",
+        "EventName": "BUS_REQ",
+        "BriefDescription": "Bus request"
+    },
+    {
+        "EventCode": "0x8190",
+        "EventName": "ISNP_HIT_RD",
+        "BriefDescription": "Snoop hit, demand instruction fetch"
+    },
+    {
+        "EventCode": "0x8191",
+        "EventName": "ISNP_HIT_NEAR_RD",
+        "BriefDescription": "Snoop hit in near cache, demand instruction fetch"
+    },
+    {
+        "EventCode": "0x8192",
+        "EventName": "ISNP_HIT_FAR_RD",
+        "BriefDescription": "Snoop hit in far cache, demand instruction fetch"
+    },
+    {
+        "EventCode": "0x8194",
+        "EventName": "DSNP_HIT_RD",
+        "BriefDescription": "Snoop hit, demand data read"
+    },
+    {
+        "EventCode": "0x8195",
+        "EventName": "DSNP_HIT_NEAR_RD",
+        "BriefDescription": "Snoop hit in near cache, demand data read"
+    },
+    {
+        "EventCode": "0x8196",
+        "EventName": "DSNP_HIT_FAR_RD",
+        "BriefDescription": "Snoop hit in far cache, demand data read"
+    },
+    {
+        "EventCode": "0x8198",
+        "EventName": "DSNP_HIT_WR",
+        "BriefDescription": "Snoop hit, demand data write"
+    },
+    {
+        "EventCode": "0x8199",
+        "EventName": "DSNP_HIT_NEAR_WR",
+        "BriefDescription": "Snoop hit in near cache, demand data write"
+    },
+    {
+        "EventCode": "0x819A",
+        "EventName": "DSNP_HIT_FAR_WR",
+        "BriefDescription": "Snoop hit in far cache, demand data write"
+    },
+    {
+        "EventCode": "0x819C",
+        "EventName": "DSNP_HIT_RW",
+        "BriefDescription": "Snoop hit, demand data access"
+    },
+    {
+        "EventCode": "0x819D",
+        "EventName": "DSNP_HIT_NEAR_RW",
+        "BriefDescription": "Snoop hit in near cache, demand data access"
+    },
+    {
+        "EventCode": "0x819E",
+        "EventName": "DSNP_HIT_FAR_RW",
+        "BriefDescription": "Snoop hit in far cache, demand data access"
+    },
+    {
+        "EventCode": "0x81B4",
+        "EventName": "DSNP_HIT",
+        "BriefDescription": "Snoop hit, data"
+    },
+    {
+        "EventCode": "0x81B5",
+        "EventName": "DSNP_HIT_NEAR",
+        "BriefDescription": "Snoop hit in near cache, data"
+    },
+    {
+        "EventCode": "0x81B6",
+        "EventName": "DSNP_HIT_FAR",
+        "BriefDescription": "Snoop hit in far cache, data"
+    },
     {
         "EventCode": "0x81B8",
         "EventName": "L1I_CACHE_REFILL_HWPRF",
@@ -1712,6 +1947,11 @@
         "EventName": "L1I_CACHE_HIT_RD",
         "BriefDescription": "Level 1 instruction cache demand fetch hit."
     },
+    {
+        "EventCode": "0x81C1",
+        "EventName": "L2I_CACHE_HIT_RD",
+        "BriefDescription": "Level 2 instruction cache demand fetch hit"
+    },
     {
         "EventCode": "0x81C4",
         "EventName": "L1D_CACHE_HIT_RD",
@@ -1722,6 +1962,11 @@
         "EventName": "L2D_CACHE_HIT_RD",
         "BriefDescription": "Level 2 data cache demand access hit, read."
     },
+    {
+        "EventCode": "0x81C6",
+        "EventName": "L3D_CACHE_HIT_RD",
+        "BriefDescription": "Level 3 data cache demand hit, read"
+    },
     {
         "EventCode": "0x81C8",
         "EventName": "L1D_CACHE_HIT_WR",
@@ -1732,6 +1977,16 @@
         "EventName": "L2D_CACHE_HIT_WR",
         "BriefDescription": "Level 2 data cache demand access hit, write."
     },
+    {
+        "EventCode": "0x81CC",
+        "EventName": "L1D_CACHE_HIT_RW",
+        "BriefDescription": "Level 1 data cache demand access hit"
+    },
+    {
+        "EventCode": "0x81CD",
+        "EventName": "L2D_CACHE_HIT_RW",
+        "BriefDescription": "Level 2 data cache demand access hit"
+    },
     {
         "EventCode": "0x81D0",
         "EventName": "L1I_CACHE_HIT_RD_FPRFM",
@@ -1747,11 +2002,31 @@
         "EventName": "L1I_CACHE_HIT_RD_FHWPRF",
         "BriefDescription": "Level 1 instruction cache demand fetch first hit, fetched by hardware prefetcher"
     },
+    {
+        "EventCode": "0x81E5",
+        "EventName": "L2D_CACHE_HIT_RD_FHWPRF",
+        "BriefDescription": "Level 2 data cache demand first hit, read, fetched by hardware prefetcher"
+    },
+    {
+        "EventCode": "0x81E6",
+        "EventName": "L3D_CACHE_HIT_RD_FHWPRF",
+        "BriefDescription": "Level 3 data cache demand first hit, read, fetched by hardware prefetcher"
+    },
+    {
+        "EventCode": "0x81E9",
+        "EventName": "L2D_CACHE_HIT_WR_FHWPRF",
+        "BriefDescription": "Level 2 data cache demand access first hit, write, fetched by hardware prefetcher"
+    },
     {
         "EventCode": "0x81EC",
         "EventName": "L1D_CACHE_HIT_RW_FHWPRF",
         "BriefDescription": "Level 1 data cache demand access first hit, fetched by hardware prefetcher."
     },
+    {
+        "EventCode": "0x81ED",
+        "EventName": "L2D_CACHE_HIT_RW_FHWPRF",
+        "BriefDescription": "Level 2 data cache demand access first hit, fetched by hardware prefetcher"
+    },
     {
         "EventCode": "0x81F0",
         "EventName": "L1I_CACHE_HIT_RD_FPRF",
@@ -1767,6 +2042,11 @@
         "EventName": "L1I_CACHE_HIT",
         "BriefDescription": "Level 1 instruction cache hit."
     },
+    {
+        "EventCode": "0x8201",
+        "EventName": "L2I_CACHE_HIT",
+        "BriefDescription": "Level 2 instruction cache hit"
+    },
     {
         "EventCode": "0x8204",
         "EventName": "L1D_CACHE_HIT",
@@ -1782,6 +2062,11 @@
         "EventName": "L1I_CACHE_HIT_PRFM",
         "BriefDescription": "Level 1 instruction cache software preload hit"
     },
+    {
+        "EventCode": "0x820D",
+        "EventName": "L2D_CACHE_HIT_PRFM",
+        "BriefDescription": "Level 2 data cache software preload hit"
+    },
     {
         "EventCode": "0x8240",
         "EventName": "L1I_LFB_HIT_RD",
@@ -1807,6 +2092,16 @@
         "EventName": "L2D_LFB_HIT_WR",
         "BriefDescription": "Level 2 data cache demand access line-fill buffer hit, write."
     },
+    {
+        "EventCode": "0x824C",
+        "EventName": "L1D_LFB_HIT_RW",
+        "BriefDescription": "Level 1 data cache demand access line-fill buffer hit"
+    },
+    {
+        "EventCode": "0x824D",
+        "EventName": "L2D_LFB_HIT_RW",
+        "BriefDescription": "Level 2 data cache demand access line-fill buffer hit"
+    },
     {
         "EventCode": "0x8250",
         "EventName": "L1I_LFB_HIT_RD_FPRFM",
@@ -1822,11 +2117,36 @@
         "EventName": "L1I_LFB_HIT_RD_FHWPRF",
         "BriefDescription": "Level 1 instruction cache demand fetch line-fill buffer first hit, recently fetched by hardware prefetcher"
     },
+    {
+        "EventCode": "0x8264",
+        "EventName": "L1D_LFB_HIT_RD_FHWPRF",
+        "BriefDescription": "Level 1 data cache demand line-fill buffer first hit, read, recently fetched by hardware prefetcher"
+    },
+    {
+        "EventCode": "0x8265",
+        "EventName": "L2D_LFB_HIT_RD_FHWPRF",
+        "BriefDescription": "Level 2 data cache demand line-fill buffer first hit, read, recently fetched by hardware prefetcher"
+    },
+    {
+        "EventCode": "0x8268",
+        "EventName": "L1D_LFB_HIT_WR_FHWPRF",
+        "BriefDescription": "Level 1 data cache demand access line-fill buffer first hit, write, recently fetched by hardware prefetcher"
+    },
+    {
+        "EventCode": "0x8269",
+        "EventName": "L2D_LFB_HIT_WR_FHWPRF",
+        "BriefDescription": "Level 2 data cache demand access line-fill buffer first hit, write, recently fetched by hardware prefetcher"
+    },
     {
         "EventCode": "0x826C",
         "EventName": "L1D_LFB_HIT_RW_FHWPRF",
         "BriefDescription": "Level 1 data cache demand access line-fill buffer first hit, recently fetched by hardware prefetcher."
     },
+    {
+        "EventCode": "0x826D",
+        "EventName": "L2D_LFB_HIT_RW_FHWPRF",
+        "BriefDescription": "Level 2 data cache demand access line-fill buffer first hit, recently fetched by hardware prefetcher"
+    },
     {
         "EventCode": "0x827C",
         "EventName": "L1D_LFB_HIT_RW_FPRF",
@@ -1847,6 +2167,16 @@
         "EventName": "L2D_CACHE_PRF",
         "BriefDescription": "Level 2 data cache, preload or prefetch hit."
     },
+    {
+        "EventCode": "0x8286",
+        "EventName": "L3D_CACHE_PRF",
+        "BriefDescription": "Level 3 data cache, preload or prefetch hit"
+    },
+    {
+        "EventCode": "0x8287",
+        "EventName": "LL_CACHE_PRF",
+        "BriefDescription": "Last level cache, preload or prefetch hit"
+    },
     {
         "EventCode": "0x8288",
         "EventName": "L1I_CACHE_REFILL_PRF",
@@ -1862,6 +2192,16 @@
         "EventName": "L2D_CACHE_REFILL_PRF",
         "BriefDescription": "Level 2 data cache refill, preload or prefetch hit."
     },
+    {
+        "EventCode": "0x8298",
+        "EventName": "LL_CACHE_RW",
+        "BriefDescription": "Last level cache demand access"
+    },
+    {
+        "EventCode": "0x8299",
+        "EventName": "LL_CACHE_PRFM",
+        "BriefDescription": "Last level cache software preload"
+    },
     {
         "EventCode": "0x829A",
         "EventName": "LL_CACHE_REFILL",
@@ -1872,6 +2212,26 @@
         "EventName": "L3D_CACHE_REFILL_PRF",
         "BriefDescription": "Level 3 data cache refill, prefetch."
     },
+    {
+        "EventCode": "0x82A0",
+        "EventName": "MEM_ACCESS_RW",
+        "BriefDescription": "Data memory access, demand access"
+    },
+    {
+        "EventCode": "0x82A1",
+        "EventName": "INST_FETCH_RD",
+        "BriefDescription": "Instruction memory access, demand fetch"
+    },
+    {
+        "EventCode": "0x82FA",
+        "EventName": "DTLB_WALK_HWPRF",
+        "BriefDescription": "Data TLB hardware prefetch access with at least one translation table walk"
+    },
+    {
+        "EventCode": "0x82FE",
+        "EventName": "L1D_TLB_HWPRF",
+        "BriefDescription": "Level 1 data TLB access, hardware prefetch"
+    },
     {
         "EventCode": "0x8320",
         "EventName": "L1D_CACHE_REFILL_PERCYC",
@@ -1887,6 +2247,26 @@
         "EventName": "L1I_CACHE_REFILL_PERCYC",
         "BriefDescription": "Level 1 instruction or unified cache refills in progress."
     },
+    {
+        "EventCode": "0x835D",
+        "EventName": "SE_SPEC",
+        "BriefDescription": "Operation speculatively executed, Advanced SIMD, SVE or SME data processing"
+    },
+    {
+        "EventCode": "0x835E",
+        "EventName": "SME_INST_SPEC",
+        "BriefDescription": "Operation speculatively executed, SME"
+    },
+    {
+        "EventCode": "0x835F",
+        "EventName": "SE_INST_SPEC",
+        "BriefDescription": "Operation speculatively executed, Advanced SIMD, SVE, SME"
+    },
+    {
+        "EventCode": "0x8380",
+        "EventName": "ZA_ACTIVE",
+        "BriefDescription": "PSTATE.ZA active cycles"
+    },
     {
         "EventCode": "0x8431",
         "EventName": "ASE_FP_VREDUCE_SPEC",
diff --git a/tools/perf/pmu-events/arch/arm64/mapfile.csv b/tools/perf/pmu-events/arch/arm64/mapfile.csv
index 9cbcd200a798..ca4928a8f8c0 100644
--- a/tools/perf/pmu-events/arch/arm64/mapfile.csv
+++ b/tools/perf/pmu-events/arch/arm64/mapfile.csv
@@ -39,6 +39,7 @@
 0x00000000410fd830,v1,arm/neoverse-v3ae,core
 0x00000000410fd840,v1,arm/neoverse-v3,core
 0x00000000410fd870,v1,arm/neoverse-n3,core
+0x00000000410fd8a0,v1,arm/c1-nano,core
 0x00000000410fd8e0,v1,arm/neoverse-n3,core
 0x00000000420f5160,v1,cavium/thunderx2,core
 0x00000000430f0af0,v1,cavium/thunderx2,core

-- 
2.43.0

