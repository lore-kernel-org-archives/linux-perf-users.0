Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608101;
	b=oEW9+fN0MRtFfA2oDnSRpNLumS0scxB/kjW0QjZyMmc0MPeXp+ivLiFeJ3Vxl0UbBLxh
	 wsh0zmQojhtww0qt62PCk+IqPVyrxuCIZ9dFbivN2wcYcMMbxw5QoA27gt+UKIf+oQVnP
	 sYAUF3oX/VvmpG2wCxnGc+GK8Q4Z8leQMY4qYndijP+tkimxPO3FUlngWvqodAgC5dOdv
	 TzPlw0WsLqcj6mFdjdw4ieE5b3ijnBSA+eqpytoVCquyQtPCwjEgrRGSy73lmuUW4dYzw
	 uO0SZkUcgozVERZAgh9MTHMYg95PZ9XD3BOPUdeRE1G9rvkjj/ZoNVyKOlHuY2VdpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Eaob/F/91E9mLcYbXoDDfCpLRP/MmrgtwYz530ryx1M=;
	b=rDwJHXTyEEBQDylhCAQwhjwNjyJTH05/LTH//WKlO3pD/Icyqn/WQMjcRXq31T9X+PJr
	 GUGCeEf7Bo2cwbHYWfT/0FqTbq/yHkarz5FW/HJqN5gib6gqth7LPnPcw+L7882WWMlrh
	 vxKz4fXKnKNg0Am6UZwR1Egwo7wZx8MQlx7HCBdTFZQ2wQ7UzhqTVhgv4P2ctiU6J+2lh
	 FAJDR4gqaMvYLcyebINGOdthjwvs/ie52l0uJ9Epr1kHaZlxW5yBHZH4T9zevmlrWy1B7
	 xpscODCTTcGxpjuxIrRwdY+2jF1trzc/dkHEoDDVWYS18bpeRxCV7XZdU8pYGaupXdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ6736ak;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383AD606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 05:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ6736ak
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbaf7b53d5so928376a91.0
        for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 21:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608100; x=1799212900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eaob/F/91E9mLcYbXoDDfCpLRP/MmrgtwYz530ryx1M=;
        b=UJ6736ak4+lg8eY+D/c3zHLxPHD2DGYlN5VlKrSr0hMRjozlAYkQ5VBFca/m6Jq/mR
         mhB0XhtTjce0tZQc6ocD6S/N0OyamPqRBFSCfzTV1BR4PD60PaQdXOt54h/p07y95qAC
         ILsSDyammaCuEI061x/hMBmt58Lw9IvUHH+w+htpg9XQWddvxpQkStuLSh7iMthpK4x7
         +dxMoocZUmfgSNfhGXBhE65EcHTE+P9RBMPSRJSqe6ppqtKUc2Eck6CHK6r/+vMnXiEn
         dTX6nWMGc6yaDGbLUrax1JpesBPKhjRdgBsHTzkU2WGMfC4SSCSVb270snVAxJ/jqmIJ
         paOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608100; x=1799212900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eaob/F/91E9mLcYbXoDDfCpLRP/MmrgtwYz530ryx1M=;
        b=psxNnP1slWUuGfydJMZhOBWRGUjYbMuZ4r/AHgVE1qqnuc2w7SzmFQY8Ljgz/Hertv
         4aTmP3Lt8mkSaYxZ4wNoNw48jX9wii4suAiga+IzFL6cUPmZjOheVEoCCOfTeVzawqo6
         w5bVDzqGiATXZ8N0LB2sJWv7LiI7rQEqnO06PajjsWcYTQoCRbtWTuVnUEM330QS5hqo
         /cxZOa5nGst2ruHtFdYHSeilzqivxoNuqzTZ6LjSZeQk/3fI4PkmnC1cQjd+W9o4loAB
         DBeeUVU+4B+q306PCfXx7aeydGP/TarJA5n1/z8+d6EiP45I9MhUdRLuyhIa3eREg5/P
         4NGg==
X-Gm-Message-State: AB4q+uHQWfXmJxQs9+tXj5xB648mB3sqv73S5g+JMFuSJ5ROlJq6pTpu
	2iEpMT/V9p2QGd6pe4Z1lUnx7CnXvQRufvWkdeoO2gvWgo9HqX8Zk5nE
X-Gm-Gg: AZFdTZcyl8XPa1+k6eONCgZasx4B5zqh7J0ibwO8dP5K2WRk1GPlwF52m6txP5Phk14
	y1XgBTsyBz5YM+1aE+GTlfjZwhnxzS0IyAFxMiEbk29djhnA+o6Qj9LXfD4TFkgc//xxHFVRUqB
	hd/ebz7lNemcChhbHebu+apdoFPAApF4vGYyWyivBQB9Afkq27noCSuArj4z+G7F1Dt1Akx0m2I
	oObOdGxw+7okEFGlqI/zTVLnaupXS92SVsCoGcTYsV8/t0QCNqx8YJHE8KF6PEWlVxgD6t92tIP
	aHs/vePQeAtKlbN0vTg1GZehTlUbKyT9mUfTldRM1YAaiPQRXRvs1fCzsVwt/DU/mgUXalM+Dea
	z/7N32bqRihu/PWvijhBJIDyP3ixG6Mrv7AhxFOo7PubvISQBECvH+uL3QYol57kMzGgm6iJyS3
	fRwg3D6qmWDfgWYpJKPHG1VP9NRQE7dKrLmhUBiI5BBoLcSPULBTqrvoGYNom02qBpDa94K4BGN
	mXvEtIIi1FyuCG8b2oAP9w4GFXG5BnM9RHPBroouV0uHspFSZMLQL9OVc2rvBUt2/t0fin8Oysn
	XHCn/S2VCyL+A3dCzuRoeBjpTdIY3uS0FiH4odni5TJc6fJgJvH6KnwoaxCVOfp/Pb6iPw4=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9fce:68f6 with SMTP id 98e67ed59e1d1-3bbbafad727mr36655188a91.2.1798608100407;
        Tue, 29 Dec 2026 21:21:40 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm8798608a91.1.2026.12.29.21.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:40 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@arm.com>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] perf arm-spe: out-of-bounds reads on unvalidated ARM SPE metadata in perf.data
Date: Wed, 30 Dec 2026 05:21:32 +0000
Message-ID: <20261230052132.1255-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

perf report crashes on crafted perf.data files that carry an ARM SPE
PERF_RECORD_AUXTRACE_INFO record with a malformed metadata blob. There
are two distinct memory-safety issues in
arm_spe__alloc_metadata() (tools/perf/util/arm-spe.c), and one more
directly downstream of it; all need nothing but read access to the
file.

1. Short metadata blob. The caller only enforces

     header.size >= sizeof(perf_record_auxtrace_info) +
                    ARM_SPE_AUXTRACE_V1_PRIV_SIZE          /* 16 */

   but the v2 parse path then unconditionally reads the four header
   words ptr[0..3] (32 bytes). A metadata blob of 24 bytes (the only
   size in 17..31 that survives the 8-byte event alignment check in
   perf_session__process_event()) makes the read of
   ptr[ARM_SPE_CPUS_NUM] land 8 bytes past the blob. Placing that
   event at the very end of the data section puts the load beyond the
   end of the data-section mapping: SIGBUS in arm_spe__alloc_metadata
   (arm-spe.c:1607).


  ERROR: AddressSanitizer: BUS on unknown address (pc 0x57e7a0474ae2 bp 0x7ffcd74fb060 sp 0x7ffcd74fae20 T0)
  The signal is caused by a READ memory access.
  Hint: this fault was caused by a dereference of a high value address (see register values below).  Disassemble the provided pc to learn which register was used.
      #0 0x57e7a0474ae2 in arm_spe__alloc_metadata util/arm-spe.c:1607
      #1 0x57e7a0474ae2 in arm_spe_process_auxtrace_info util/arm-spe.c:1965
      #2 0x57e7a03aaa62 in perf_event__process_auxtrace_info util/auxtrace.c:1421
      #3 0x57e7a016904a in perf_session__process_user_event util/session.c:2430
      #4 0x57e7a0172618 in perf_session__process_event util/session.c:3063

2. Unvalidated hdr_sz. ptr[ARM_SPE_HEADER_SIZE] is used both as a
   u64-word offset (ptr += hdr_sz) and in an unsigned subtraction
   (metadata_size - hdr_sz * sizeof(u64)) whose result is truncated to
   an int. With hdr_sz = 0x1fffffff and metadata_size = 48, the
   subtraction underflows and truncates to +48 while the per-CPU
   pointer sits about 4 GiB past the buffer; the following memcpy()
   reads from a wild address: SIGSEGV in
   arm_spe__alloc_per_cpu_metadata (arm-spe.c:1573). Negative
   truncations fail cleanly in zalloc(), so only the wrap case
   crashes, but neither case is checked against the real metadata
   size.


  ERROR: AddressSanitizer: SEGV on unknown address 0x72bfc1d06008 (pc 0x72bec2509395 bp 0x7ffcf4063770 sp 0x7ffcf4063528 T0)
  The signal is caused by a READ memory access.
      #0 0x72bec2509395  (/lib/x86_64-linux-gnu/libc.so.6+0x1a1395) (BuildId: f4b9688e06e5cbd9a4d6ce8cb3c53d639fc8db42)
      #1 0x63754e09dc0b in memcpy /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
      #2 0x63754e09dc0b in arm_spe__alloc_per_cpu_metadata util/arm-spe.c:1573
      #3 0x63754e09dc0b in arm_spe__alloc_metadata util/arm-spe.c:1622
      #4 0x63754e09dc0b in arm_spe_process_auxtrace_info util/arm-spe.c:1965

3. Related, found during validation: per_cpu_sz is never checked
   against the per-CPU entry size the format implies
   (ARM_SPE_CPU_PRIV_MAX). With nr_cpu = 2 and 16-byte per-CPU
   entries, allocation succeeds and arm_spe__is_homogeneous()
   unconditionally reads the MIDR at word 3 of each entry -- an 8-byte
   read past each 16-byte allocation (AddressSanitizer:
   heap-buffer-overflow read in arm_spe__is_homogeneous,
   arm-spe.c:1939).


  READ of size 8 at 0x502000000a28 thread T0
      #0 0x57994bd27dc0 in arm_spe__is_homogeneous util/arm-spe.c:1939
      #1 0x57994bd27dc0 in arm_spe_process_auxtrace_info util/arm-spe.c:1992
      #2 0x57994bc59a62 in perf_event__process_auxtrace_info util/auxtrace.c:1421
      #3 0x57994ba1804a in perf_session__process_user_event util/session.c:2430
      #4 0x57994ba21618 in perf_session__process_event util/session.c:3063

Reproducer (writes the files by hand, no SPE hardware involved; I can
send the generator and the sanitizer logs): poc.c generates
poc_short24.data, poc_hdrsz.data and poc_smallcpu.data; run
`perf report --stdio -i poc_short24.data` etc. on an ASan build of
tools/perf.

The 2026-07 auxtrace hardening series
(https://lore.kernel.org/all/20260727161705.64807-1-acme@kernel.org/)
added the *nr_cpu <= 0 guard in this function but left these three paths as
they were. On master ec4bfec84a86 (2026-12-29) tools/perf/util/arm-spe.c is
identical to the tested commit, so all three still reproduce there.

Patch below (against tools/perf, no kernel Fixes: tag applies): reject
blobs shorter than the v2 header (metadata_size < ARM_SPE_AUXTRACE_PRIV_MAX
* sizeof(u64)), require hdr_sz > 0 and hdr_sz * sizeof(u64) <=
metadata_size, and require per_cpu_sz >= ARM_SPE_CPU_PRIV_MAX *
sizeof(u64). With it, every crafted file is rejected with the usual
"Failed to parse Arm SPE metadata." (the hdr_sz file, which used to
take a wild pointer, is stopped by the hdr_sz check); a well-formed v2
file still parses under perf report and perf script.


I can send the generator for the perf.data files and the sanitizer logs
if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

---
 tools/perf/util/arm-spe.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
diff --git a/tools/perf/util/arm-spe.c b/tools/perf/util/arm-spe.c
index 8d95df2..46c14b0 100644
--- a/tools/perf/util/arm-spe.c
+++ b/tools/perf/util/arm-spe.c
@@ -1602,6 +1602,15 @@ static u64 **arm_spe__alloc_metadata(struct perf_record_auxtrace_info *info,
 		return NULL;
 	}
 
+	/*
+	 * The v2 header is ARM_SPE_AUXTRACE_PRIV_MAX u64 words long;
+	 * refuse to read it out of a shorter blob.
+	 */
+	if (metadata_size < ARM_SPE_AUXTRACE_PRIV_MAX * sizeof(u64)) {
+		*ver = 0;
+		return NULL;
+	}
+
 	*ver = ptr[ARM_SPE_HEADER_VERSION];
 	hdr_sz = ptr[ARM_SPE_HEADER_SIZE];
 	*nr_cpu = ptr[ARM_SPE_CPUS_NUM];
@@ -1610,6 +1619,14 @@ static u64 **arm_spe__alloc_metadata(struct perf_record_auxtrace_info *info,
 	if (*nr_cpu <= 0)
 		return NULL;
 
+	/*
+	 * hdr_sz is the v2 header size in u64 units.  It has to stay
+	 * inside the metadata blob, otherwise ptr lands outside of it
+	 * and the metadata_size subtraction below underflows.
+	 */
+	if (hdr_sz <= 0 || (u64)hdr_sz * sizeof(u64) > metadata_size)
+		return NULL;
+
 	metadata = calloc(*nr_cpu, sizeof(*metadata));
 	if (!metadata)
 		return NULL;
@@ -1618,6 +1635,14 @@ static u64 **arm_spe__alloc_metadata(struct perf_record_auxtrace_info *info,
 	ptr += hdr_sz;
 	per_cpu_sz = (metadata_size - (hdr_sz * sizeof(u64))) / (*nr_cpu);
 
+	/*
+	 * Each per CPU entry has to at least hold the
+	 * ARM_SPE_CPU_PRIV_MAX parameters: consumers read the MIDR at
+	 * ARM_SPE_CPU_MIDR unconditionally (arm_spe__is_homogeneous()).
+	 */
+	if (per_cpu_sz < (int)(ARM_SPE_CPU_PRIV_MAX * sizeof(u64)))
+		goto err_per_cpu_metadata;
+
 	for (i = 0; i < *nr_cpu; i++) {
 		metadata[i] = arm_spe__alloc_per_cpu_metadata(ptr, per_cpu_sz);
 		if (!metadata[i])
Message-ID: <20261230131557.594396400-1-junzheyu1@gmail.com>
