Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660168;
	b=sUCoztfceNmpaVpuiSgCfr27vs4KZSOtErtdWSAOuyMLfUNJZnDsEQShLrnDoDv1D2Hm
	 IIDZsz5GLFqwBH0+Tzio+5Al8AqPS9xoqqV875APmjFl0Wq4Vzwz0GiIHOCwAhc3J7zCs
	 mBAQZeStSbkYVnkbltdkLvrj3nSBFyfwjhgZ80oB+Sl/VI2nYH5oxsnDeUIAFPvFKjpHS
	 AT9Nr6Hy/0FsBBCpfhRByhFLT566pd5Lvc8Y4O1L6UdUWX18NkqBon+8X7kw7o2bHHKpC
	 3m/0ilu9tvOi+X+5CRyg16OixKm65QZv5VLClUHKfuEKKl5PxgcNoL+jLRxzoOgcfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LcqyNPAKcsy/SsYXM/8DqABOFbZTX1vSeVre/BrTJBw=;
	b=24TaGzOaEvyS1+9ZYEw2JbikKRW18AHsafSPnHZTNQ+natsYsxFtns53sr9e1OLbdFCL
	 TmF8PM3cq93Tc9vhpDWqKahYpY8qus0u8oGziJ+cAhsEbfwMOnaihD6PRuhT/GHegMKYH
	 s7XY69C5wy/OcWzy7in0KEYlEVz253pqO+6Oo82MobnHRzS/ubPSLpdre0AlhuSB3q8cq
	 Abs6U+MWo5QNIF3Kk3K3LWfCEBjjCW6KAWa23io1GL9iuWyyEn8fqpsURsaW0xYDCdauq
	 cVSlsxq6jd9p1qdx1/hR+8gC0wD3/mRA8VQlHCNI8Mc2LzPiddVLIB+ZL4h9SCl34Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYXBZJEo;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2467B606A322
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 16:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2467B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYXBZJEo
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4c2da74c0so18670717b3.1
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 08:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660167; x=1797264967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcqyNPAKcsy/SsYXM/8DqABOFbZTX1vSeVre/BrTJBw=;
        b=YYXBZJEolqBU7ZRB2N7tKXRmROupvI5PZQ3KVstOWbJVzOb2OnjXTSf6GOFO9VPaRq
         VB3/GZ2HGH+7sMNc3DMGl04im0ffPKjHN8LI0Rvu4SKYSMEdvr0Mpyy0YA0NNZHwZQrI
         BlFZkVsh70mI60wLER1HWqKgELX3c349Gq9c9XEQdIF02OM1fyio3hNFr6sUED34zEft
         w3/f4OXe0wzYPerwziyAMpyo4fltcAexlLkQlZKPxtjtdK5UUXKeDrGYWWqsk4jOYqFA
         FqAl9AjLTb3qTT6bZZlJGofk82uhIZ74/YEh1r3uVqXKnokY5jGDJ5PizRwrFRHGgzck
         rEUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660167; x=1797264967;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcqyNPAKcsy/SsYXM/8DqABOFbZTX1vSeVre/BrTJBw=;
        b=p+WpQdEm1D0cA+4mXxziRTkgDYlCoEcHhFCU4VTb1+SkThRl0TpUJbEs1//5u+0HIx
         EFi55+6tHOrzQt/AZQkSaMWBVV48HPNCYEaRa67HtslE61xs6wac59FXm2OT/z6vk+g4
         tZsDTsYd3dWHLHvwlyX7qbF0NbT/bn4uWm79TaObRBgMg+QTLa7uWxZUwRLAlAg68f6+
         Z0OLAv8n/srNllEzvTBteQaB0OEVZZoearRw1c8S/O9YiXxU0tpu2osk3uFVyV4cK4En
         Jr2AhVgunEQ0HThqtVp3GhUmgT+IxumHscFsr1smNeX/8XP/xprGQ7sSFdPPZYYe8dbE
         wQuA==
X-Forwarded-Encrypted: i=1; AL+hErEXG7HWoW3qULtYnOQmvdmpxwq0LFI1gckwV2JCQLv4MbLDHCS+8IaOBKUADd//ZWQKiIMg4LG+r7TVbdwcd3Vb@vger.kernel.org
X-Gm-Message-State: AB4q+uF3WnXboweyH/8WGUjTIXoyjPgHZktBEZjm5zRPhNYvQbCzr9Vn
	SaePQ/8fmpPS4TeZ5hdVzD47zYwJao4Ci+VbNAxBjICifDRVcsEVB/+Q
X-Gm-Gg: AZFdTZctbX2rp/1xr69WYAjp+aqsyoczt7YL1f9CbfqZm0gvd9niMrBF3jaVaOgydOw
	OygGRby5w4qPw1mqGCA8+Sg2W63Xkk4W/vClyqUaVG9l+6xAeclOH/GcDtfpEVoivplPuLuw+IQ
	s7fK+Yz610KtZ7AY8lHzysAbge2Jy7GuJgxpN8RrPBElHFxmidwbGPvOnmPubH/32WpCvhnRG53
	EuKGGk84nA9+tAeJvdPFHvnSQ8WVDo3LSh4YaHCn+H/VAhjDnpej7ZQepG/1Ii77FH2v/PWQFu5
	RS8mkn4N65e6mubtWV8q4V9VcQ6MWs6jK5BRw6NnY7Bc4yWvt8FwuTtxHdYC2ZlC2u58jk2D5ow
	VZsHyiN1Q3WeHKXODHckOWjeRm7/07TXYvUkNd/p7y7NOiymghJwJOS+UkkD5cWcTflvNxp5+63
	/6zxWgyf7Fi+U+6aYRos/FE+E1yJYMOMt2w8NV/sQHzf5atPxP0w+XNeyOHpsvUIGTU+Pegj1In
	UdePIoQfMypMHyH2If4BXhZTt8D+i+vNuKrQev9CzetBdrJGP3GNuycwuIqiPh6erMIiVyAK8fK
	psG5O5vSg/0A2B1kPBfEAn/1ndIIsqNV8dM8VWKoZOanOAydzsJAthQix70e3cVwDGi2elKDEBv
	Jf4M3E99XERRHvJJMWZvQVYIjTz3IA1qL8xFTpFlMOKg5
X-Received: by 2002:a05:690c:9a0a:b0:8b4:dd8e:b49 with SMTP id 00721157ae682-8b659dad698mr42444927b3.7.1796660167130;
        Mon, 07 Dec 2026 08:16:07 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:06 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 0/4] perf python: Add a script to open profiles in the Perfetto UI
Date: Mon,  7 Dec 2026 16:15:57 +0000
Message-ID: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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

This series adds a perf script that converts the samples in a perf.data
file to a Perfetto trace and opens it in the Perfetto UI
(https://ui.perfetto.dev):

  $ perf record -g -- ./workload
  $ perf script perfetto

Unlike a flame graph, the trace keeps the time of every sample, so you
can see what each thread was running over time, get a flame graph for
any time range, thread or process, and query the samples with SQL.

The samples are written as Perfetto StackSample packets [1]. The few
protobuf messages needed are encoded by hand, so the script only needs
the Python standard library.

 - Patches 1 and 2 add what the script needs from the perf module:
   whether a frame is in the kernel, and the clock from perf record -k.
 - Patch 3 adds the script and a shell test.
 - Patch 4 compresses the trace (zstd, or gzip on Python < 3.14), which
   makes it 3-4x smaller.

I compared the output with perf report and perf script --no-inline
(the perf module doesn't expand inlined frames). The samples, their
periods and their callchains match for:
 - cpu-clock, cycles and {cycles,instructions} groups
 - recordings with and without callchains
 - perf record -k CLOCK_MONOTONIC and CLOCK_BOOTTIME
 - pipe mode (perf record -o - | perf script perfetto -i -)
 - system-wide recordings
v1 was tested on x86 and arm64, and v2 again on x86.

DWARF callchains need a separate fix to the perf module, "perf python:
Accept events larger than union perf_event" [2]. Without it, the script
exits with an error on --call-graph dwarf recordings.

Changes in v2:
 - Rename the new callchain_node attribute to is_kernel (Namhyung)
 - Treat a pid or tid of -1 as missing: the perf module reports them as
   signed, so the 0xffffffff check never matched (sashiko)
 - Drop the Assisted-by tags (Namhyung)
 - Rebase on perf-tools-next

v1: https://lore.kernel.org/linux-perf-users/20261115003916.1873857-1-lalitmaganti@gmail.com/

[1] https://github.com/google/perfetto/blob/main/protos/perfetto/trace/profiling/stack_sample.proto
[2] https://lore.kernel.org/linux-perf-users/20261018074528.974953-1-lalitmaganti@gmail.com/

Lalit Maganti (4):
  perf python: Add is_kernel attribute to callchain_node
  perf python: Add clockid attribute to session
  perf python: Add perfetto script to open profiles in the Perfetto UI
  perf python: Compress the traces of the perfetto script

 tools/perf/python/perf.pyi                |   2 +
 tools/perf/python/perfetto.py             | 676 ++++++++++++++++++++++
 tools/perf/tests/shell/script_perfetto.sh |  98 ++++
 tools/perf/util/python.c                  |  17 +
 4 files changed, 793 insertions(+)
 create mode 100755 tools/perf/python/perfetto.py
 create mode 100755 tools/perf/tests/shell/script_perfetto.sh


base-commit: 0c5b14dd4501568d92fe5b61402f2f4b7089f35c
-- 
2.56.1

