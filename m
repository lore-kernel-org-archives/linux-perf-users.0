Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396398;
	b=b15Aa8pNrcMMqoS9PPSNLqc1VJBbe4u5Mtjp5AX+NPSQCuwb2CwNN0JBflIDRnYQA7nG
	 4kNGqvNXczHHqOuP7uVEO6Plou9+e9C5ubAiY2Yulo2VHmKaeevWYGVOO0/fJ5or/qvNB
	 7F+LmyWH3K1O1PFBpq28i0zDwMONdsCWEiEb5u7psNaabkqDpMpS1cLQeMlpEMOG8kMS1
	 BpYR5A0VBbuedThv0vtAaWzy4TGXCyHsbxatcXuTx29U9C2n32Ut3Zo+x/xbeLT+RWXlm
	 Qn+K75SEwqgGl9NfAlN/EklmAFIevjyVxrnZjMbvIIG2j8QM6yU4v/XwhAc1fu9s7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZaY8mXTPDEoAqRtsC6N8ORJwTojK+/jq4ejBb2WvEmY=;
	b=ZifYhVHyQQY23+ziLe1X0BoCn8d3Y4/BXhUb0asvJYurHqVoTyes3QtpNRz7zhG03ja2
	 maJB9tP5ro+iU+gcXOzXCN2LZ7+h5vZoSt6lBuJ3Jf/LKqWPm1Ex5BPnDqCKF02Iy514n
	 FFUxllFtFGegFZnxjkuHiVlaumptsAIay/hk1zVldyfnbgo8oRxE7fJ3g2x/12wGeB0f2
	 18Tv1IC3J+nqvE+yAIUAhNoDTbxdEOyq/Hi+bnrBeIsSzMD76ppU1XRS0H/kwDRMhVCsm
	 l8HYjL1PzhcEczqMPp4syTEIiECyHWutA9Ns+gcwTAYbFf4y7Hv/TJsr+qTtwGtLRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uwem9gzM;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D84606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uwem9gzM
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db763cec7so1365432d50.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396397; x=1798001197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZaY8mXTPDEoAqRtsC6N8ORJwTojK+/jq4ejBb2WvEmY=;
        b=Uwem9gzM4g2o74MXsE6/bdfdB2ZErleBJoD+O43OagDoa+Sc7maADCDocoADOWrBXc
         p0D1Sxro2v1UTmyAJs20mcJU3CL4S0UcyDrFOHUXLMhPcJL8m2cgstQfO3zQfn1fq8mv
         d+M22ohvsuyERfQL++LAEBPGaHVf91lVjo13AYCcizE+VALrGu1Ztg8BwIJegHYqpdIY
         HaBH/tGCB+5G11FeUyy/zXrT6FmH+FDS+jwAeG9BdT15hHRUK5AfLMov9um6Je1/mwHb
         gni5BvD5y+QOPw9EpcnjszgMv0mGfXm/m30ynpoG9349mT2wIpZAnmGBDLJEj0ubfYD9
         nD2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396397; x=1798001197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZaY8mXTPDEoAqRtsC6N8ORJwTojK+/jq4ejBb2WvEmY=;
        b=oUpbvMpCD7iGlBtRkGw9PL3Cu1hLHrZaCzH+A1XT5zUJhe380yEI4FK0wjunjuGvDA
         Q7XryGyvBlfrPVGVcRosbAs+RBs/Pfh9+k9S6vL3hpHrhbfYNn2s3q6JREubh1S9wafv
         855L7fh3UfZ9wjnEAh59Sc+ShcQ7/w5ckDuc3d6rWx0GZYEDtI7Edq8cvbgNMEBavont
         4OuV9+VdlItgRDLvcreASHh4hqNZ8u3Bh38ntjuxvecTfSKvFJe0k/xIpRe78u4Th57z
         TiUrn3wlr1nvIq3v0h/Kc6OxyTl7Nyf6ntkZttxUBHyMpFKeFDvEPeMYKy2KbZy7Aj49
         FfTQ==
X-Forwarded-Encrypted: i=1; AL+hErEPxAgh0M+rWr/tffjoiF/7mrANlfLhyztTGffRqeZkFeZ7VmhI3KMEKsN3jDTFIKuK2ml7xWRPT115tQZUpvWa@vger.kernel.org
X-Gm-Message-State: AB4q+uH/cBUp+1pkUuLjBa/qNvSir2oH2dh7lGShJWhLNEGaYbGRSS21
	dS15Nd9l4bx2kQBIKiilVCluhGu0vHyPUFPkmMYiJiW8/stU6NVaeLI/
X-Gm-Gg: AZFdTZf5We1cnfiYdpi7DKlvbfzmmiMapnNF0LpeUkhoY3TIteUbURrDQghEQNsYf3z
	XBqxQFh1ngXcm3/kwehoOkLymvvIwKHEenVf+Ohntmrgn0sE8L66LMhjW48n3AkJMDLOZa3Qmra
	L7HLXlFoihwww74mj25wlaYuxhZbTyK7a8XBQokpO01c82sz7VItESw+OZEUdrYJbWibs1LHXFt
	yqdJsuQ6nUzwOV/ArqQkwU4SFyhWPNDRhb/YLdrOF8vuz+QoIxhHIErxiRWtSRvFXAnspyTcZtO
	d7xbAhemFA10/yEQ4aDzrYl+vWbQAK8HFffauHd3LgCCGxfYW++LDhvvNA1jcN2H5s+679BE/Vc
	KaK1lGb3UZf5UtuYn2zWVQasYAxDo4frVADYM9uZpOYj1a5vvLRKV3Et5dmNkWTLxsZCzDkey2v
	PQZmuV2ZN1PQh62ZsoB3QaWepNuWuXLcugFhCTM0gnQwnGUey+qEKv4k8fRyFkBPZUMaToqy4xU
	V5YMElUeLSTH5ynDXeZK2ItEdlteS7fZcr1SCW/K0WiDBZu6Ua5dn0MzA+BTZke2nVE1CyNjJGk
	ED/9dv+j5ISfm0KfXeMem8mWjWplJKXGJsY5PNnmJ8JCPq2YHghxiJwocHVuj/jl0Kd6hirIOiu
	9y03D7yB1dygk5CW7AF0vNHSGFp6gMaqhz9plZ3kZX73Gq0GXdiDkw45Zp0tZyEEw
X-Received: by 2002:a05:690e:43d7:b0:67c:54a6:90cb with SMTP id 956f58d0204a3-680a44562dbmr308661d50.73.1797396396690;
        Tue, 15 Dec 2026 20:46:36 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:36 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v3 0/4] perf python: Add a script to open profiles in the Perfetto UI
Date: Wed, 16 Dec 2026 04:46:28 +0000
Message-ID: <20261216044632.519985-1-lalitmaganti@gmail.com>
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
 - --call-graph dwarf recordings, with and without pipe mode
v1 was tested on x86 and arm64, v2 and v3 again on x86.

Changes in v3, all from sashiko's review of v2:
 - Convert to a temporary file and only write the output once that has
   succeeded. A failed conversion no longer deletes an existing file, and
   a recording without samples leaves no empty file behind.
 - Serve the trace at a random path, as gecko.py does, and stream it
   instead of reading it into memory
 - Update the process and thread names on every sample, so a process
   that renames itself or a reused pid gets the latest name
 - Print an error instead of a traceback when port 9001 is in use or on
   Ctrl-C
 - Build the process tree in a bytearray
 - Test: check that the trace has the compression asked for, and
   decompress it to a file instead of piping it into grep -q, which can
   make Python fail with BrokenPipeError
 - Rebase on perf-tools-next, which now has the DWARF fix

Ian: I kept encoding the protobuf messages by hand so that the script,
like the other scripts in tools/perf/python, only needs the Python
standard library. It only writes a handful of message types.

Changes in v2:
 - Rename the new callchain_node attribute to is_kernel (Namhyung)
 - Treat a pid or tid of -1 as missing: the perf module reports them as
   signed, so the 0xffffffff check never matched (sashiko)
 - Drop the Assisted-by tags (Namhyung)
 - Rebase on perf-tools-next

v2: https://lore.kernel.org/linux-perf-users/20261207161601.1483420-1-lalitmaganti@gmail.com/
v1: https://lore.kernel.org/linux-perf-users/20261115003916.1873857-1-lalitmaganti@gmail.com/

[1] https://github.com/google/perfetto/blob/main/protos/perfetto/trace/profiling/stack_sample.proto

Lalit Maganti (4):
  perf python: Add is_kernel attribute to callchain_node
  perf python: Add clockid attribute to session
  perf python: Add perfetto script to open profiles in the Perfetto UI
  perf python: Compress the traces of the perfetto script

 tools/perf/python/perf.pyi                |   2 +
 tools/perf/python/perfetto.py             | 699 ++++++++++++++++++++++
 tools/perf/tests/shell/script_perfetto.sh | 116 ++++
 tools/perf/util/python.c                  |  17 +
 4 files changed, 834 insertions(+)
 create mode 100755 tools/perf/python/perfetto.py
 create mode 100755 tools/perf/tests/shell/script_perfetto.sh


base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.56.1

