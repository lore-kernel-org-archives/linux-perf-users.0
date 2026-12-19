Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649376;
	b=WVA9xp6kM9zUAAczoyTy/k/3RVufL/E3TzWSwhRDKohWNrqGmOCYD+T7O5TUmLuN69/Q
	 9NbpqR9LS9hkiMyZwlV7D5WAxvCO8iSG6giVK9XtiyY5P82/317OGwL0b3TDWnCRxiWpD
	 52cMxO9XZQWBoO75mqgQBGgOY4m+0nvGk/s5VrZ3q9+caN75H7f4Z6Ps8xD5tfZyFq+/s
	 +MD2c/Csq/i+lbTRUDiHoN9ImV6/utPZ4rW1xw3W6txU6+9ElasuubKW2KDgJtrkGAn8L
	 /NLmxTJ8lLGD/RC/an4YHFxFOpwnTPrmMCeCMkyXqgieRUD3sDlwd41HdSBqteLiS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eh4KCHXfrClStQKemp4sj0VtcbKkuS6OyMvNs2/joI8=;
	b=zBqqHfljKaIsjmHpnEhZkB8uMvvLREltTCcGsSbCn7XFTah0+FhRcrBQ/DQ61K+293tN
	 24dW7fp1j0Br0uUn6iGPXh7BOBkC6eftxZ02fiyaPDYr3Awy9+3goNA5BxLfv+drbb4y9
	 k3ex29hV2bVvmAq6kxz6FeBXQdBgDAGQh6vp5m4MmaxpT9KAhe0Y/6Rqisk/SlWpFBYaH
	 8GeWzHLIZC/sWNhaPi5icpPB8akvSHgumKFSdXPCcwuKHb2Df6kfSkUYdXDpTOedlWUt4
	 R0Xx9GIFiUlpMio4bDw2/KCyKg4WlaiJ3haNaNcqiv0X81aRpOaAweDvkR+Gs8Hlzlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODmDTKl+;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C05606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C05606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODmDTKl+
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7f44f6e3aso12547137b3.1
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 19:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649375; x=1798254175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eh4KCHXfrClStQKemp4sj0VtcbKkuS6OyMvNs2/joI8=;
        b=ODmDTKl+/IwCoPpF2r6HPBCj1QcjMA3ElKVeCCK7IZ/z3TJPuxZwNmY5JQcxRuho8f
         HXPITWTQ3z5K3jsCDUM1/MGDddPZawqiHbIUTirZnoTmSmrNvGWIMr4qrbZNuQNAzZX9
         bB9kDNMywSlkIMx8ARwWHeDG0AxuA7pHKqeYp9a89tucxKfZxkSiZwZVZvnC601nr9Xc
         VLyubbQ/fOUUBLWzTZ1IOTBu4MdXesEPtvqWtiIsyKlYrts5VMUnMlDh/in8K+eJVA2a
         pE+FslOF3mUU0xOq+LTrI48U9r8dueUGdqNFXaeMIwpkJET66KBS8sKYvO11HwYZJzzB
         Xqdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649375; x=1798254175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh4KCHXfrClStQKemp4sj0VtcbKkuS6OyMvNs2/joI8=;
        b=vVjeSnFoQbH0n3Bk5Qj026N5z8O6cjd1gSHvHYzW85LGv3paGv6aMjH+/p72ejuQOO
         /yRIJKTkeGGd0ku+WWVKcu/WDr2CjGKPWoNSJH5GcttpXAIOEqj+vDf/IPkljAYw7M9g
         5QInyAj+Hn407XShH1qqRGKiGUW3HBHvVaY68O8tOpnqC49c2lS6X2gRncqUak+Ocr4a
         DO8uboguTHdQHBBbb6+BvjOMAh6L0tZm30cuAkZaASq8Zxp2nxQHqHB+bluBBKNmHwOL
         VRX+bp292uNNdsYHHYjKTJ5UV0TGdjZQxmOx9Jk1Yn+S1ZxidaCGxBay86i73/PrN1uX
         9flw==
X-Forwarded-Encrypted: i=1; AL+hErEWczJFktELqJU6NQE0Rh2N8HW85i2350vFK1al5pb6wOFPJY5jnHZlcoBfaGjRmmI/PfqIk6qYy82sjcG542gU@vger.kernel.org
X-Gm-Message-State: AB4q+uFkhYaDSBUanVTpHV9ZR9F6BCZuEq5IxrMlYNLxr0CXfjh3UZPD
	FV1XwvAKDW8OPTc4w96cNTtctJ/xLJWWLySR5G/2pLH/YLWBSTVxDiol
X-Gm-Gg: AZFdTZfUQJlWY7BkTmAydoOMfHy1smhrxrJrbyhsTGPc07CmfXpUuCcOgPhg6+3xJyT
	r0+u6NaO+S+kozTed0n/jCs26xJPPUZGZT1gcu+r9z4G17It8kqLVP8Z4eCXGCgTbOIq2z1jyAT
	WrdpOiNeoWEiorzyAW6vM/24spemlf3Wm2OYHYQeLTt5TikaCAkEs3AHZVqeQTSr7AKnK2SgF2y
	5VuVTI6/95S+PzgcsZElH/ONMmX8QbWWUxK0ij/Vqk9zlovJpicSm/Ll4VgUgFA2KXtAWKJiofe
	1mEDekRmeQX2DEfjEnislFGoUFMiFbYBjj7P2iKnU/IQB7DWgC1Xd+wDWRD2joiknyZJFKW3F+/
	boW7KNjQsRLk8rHJxUSoAGmgpjudsvnqJbMCpvxodsrJLD4/GdjBZbRGlmBOIAosCEIxOuklbZ4
	kuUYKHUyQ/8w1mbFz/vxrallPFHBUFdhmxgMtGF9azxi4N6Tzu5ZzbfUA//SB8ALeCFDL0R1Sfj
	hXp1e80Y9NqCQg5GsVIrGs66VbG/QepjTIJKK1mq5i+G+r58BUOxGYWq9q7VnYcJuP4AfDOlMnG
	SLDO0H3mnnfAK4mXoynB+DFNTr74TxA5XC1zvvkzxoR8pbQf0LxQRdhWGn7v/oibwquPPdLRBQZ
	bexgTy72NNsSxWquwbC/n/VrNX9LVNybsBkNbzWA4F8UOuSnNsu8pOyIHgcmZk5du
X-Received: by 2002:a05:690c:580c:b0:8b7:dfc8:d318 with SMTP id 00721157ae682-8b8e4e07396mr1027697b3.39.1797649374727;
        Fri, 18 Dec 2026 19:02:54 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:02:54 -0800 (PST)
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
Subject: [PATCH v4 0/4] perf python: Add a script to open profiles in the Perfetto UI
Date: Sat, 19 Dec 2026 03:02:46 +0000
Message-ID: <20261219030250.741496-1-lalitmaganti@gmail.com>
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
v1 was tested on x86 and arm64, v2 to v4 again on x86.

Changes in v4, from sashiko's review of v3:
 - Type the output file as IO[bytes] and serve the trace with a read
   and write loop instead of shutil.copyfileobj(). v3 failed to type
   check with older mypy versions, which the build runs if installed:
   1.0 (Debian 12) and 1.9 (Ubuntu 24.04).
 - Close the compressor even if opening the perf.data file fails
 - Open the UI through a launch page in a private directory, as gecko.py
   does, so the random path is not on the browser's command line
 - Write the trace to a temporary file next to the output, only readable
   by its owner like perf.data, and rename it into place. This replaces
   the copy from /tmp, and the server sends the trace from that open
   file instead of opening the output again by name.
 - Time out stalled connections to the server after 10 seconds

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

Changes in v2:
 - Rename the new callchain_node attribute to is_kernel (Namhyung)
 - Treat a pid or tid of -1 as missing: the perf module reports them as
   signed, so the 0xffffffff check never matched (sashiko)
 - Drop the Assisted-by tags (Namhyung)
 - Rebase on perf-tools-next

v3: https://lore.kernel.org/linux-perf-users/20261216044632.519985-1-lalitmaganti@gmail.com/
v2: https://lore.kernel.org/linux-perf-users/20261207161601.1483420-1-lalitmaganti@gmail.com/
v1: https://lore.kernel.org/linux-perf-users/20261115003916.1873857-1-lalitmaganti@gmail.com/

[1] https://github.com/google/perfetto/blob/main/protos/perfetto/trace/profiling/stack_sample.proto

Lalit Maganti (4):
  perf python: Add is_kernel attribute to callchain_node
  perf python: Add clockid attribute to session
  perf python: Add perfetto script to open profiles in the Perfetto UI
  perf python: Compress the traces of the perfetto script

 tools/perf/python/perf.pyi                |   2 +
 tools/perf/python/perfetto.py             | 741 ++++++++++++++++++++++
 tools/perf/tests/shell/script_perfetto.sh | 116 ++++
 tools/perf/util/python.c                  |  17 +
 4 files changed, 876 insertions(+)
 create mode 100755 tools/perf/python/perfetto.py
 create mode 100755 tools/perf/tests/shell/script_perfetto.sh


base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.56.1

