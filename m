Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077233;
	b=dCvDrvtGvdDI6daWrtPpkgwS5LT/LLn0ASUD9ri82B3XUX03vQMQiQQVHCdi+cnN5ma2
	 gtPbDIX6kIeKYykWqjO7qIXrVRFGI0UXelgfDDDcgBIh1bgQOHulBHey22l+IXtS6jAR1
	 HAwnwI6eb7vMx+kRqOcrlhMaWkSCxheYnhnarZtM+HaDe/E7zbf8O8wdzueLtgPyV+Y9v
	 CNwOTKIYm0PAFLngzAAE7XMcFkYBnFSVuVUvvzXeqTBjmQpxOC49Mwd2DICy+84PzOKPr
	 FtIIEKK3LjNLjiPwJTzcIX5MSsKitqP7n8phmBj/PpujFkSwba4bIgtqy4izTmVq/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Lmc5Lnh99eZ3NcgyxxPRPu17GUrEEHGwRPjaQ4OZpD8=;
	b=kOGx3WaRxyFvebprZgPbf0ig4ChhN+8KYiSRVUsteFhXv2i3Bn090yrwzw8j7xHYYU4P
	 nC2py0T7weatxs5L3JNFjFgwIZo4gQtX76EPkLsRd+7jNMHAUmXEpTUdz7KK14+XQ4plv
	 g+IeraxoZ0DV9dI4HKbChZQTWuRLvKKJjXFo4+2tTSJQN8omxpW3bOxbw6UbMt7cYJLE0
	 YniG4zQVwrOl/Mk2PctiQKq0NLS0daqr7d/AFpG7g/qDoBzExLNoeBOjtrwG8T1HONWnn
	 wi78N1O5VYMcV7mYyt9srmAco3G53q2v/HzZ03+b1Dp+LKs9570zuxIJWUhB8JLniGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i7OVAvAU;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065D3606A334
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i7OVAvAU
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so14182410eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796077232; x=1796682032; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lmc5Lnh99eZ3NcgyxxPRPu17GUrEEHGwRPjaQ4OZpD8=;
        b=i7OVAvAUX2sd6NENXXfwBzLrHHw33VEJHoq5zSA67eVhnPmIOLB+lVx5rFQkAGGe18
         HFVkE8iCbpbHwBnYSSfpCdFNsidck/gJPW9foNlQEJZYY70wkJ3Tg/RikVhz7qVn4ZMc
         h3Ld3kXepAhOUXtzKZJzBopxWzdCx8fTQapDLaChVRwWnuaFNmPlkYCT/CToEPwX2jCM
         3QAHDUT0L1Kjfh7QXHxbejMXI6z/FAqGBUYwYwUa2dk1lWNzhQp+qKleI4U2WQK/DdzS
         6grAk9I3A5KlQ+V4+LhN3HzGS9WnEI3TOkoOMt1BAFjpdc/SFZywrgKz3Sv09jsmQfen
         UiEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077232; x=1796682032;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lmc5Lnh99eZ3NcgyxxPRPu17GUrEEHGwRPjaQ4OZpD8=;
        b=FwVuzba4zZCP5fVVnnGWbzAUsePe8wXGxHMNUikro352UKatTmpJY9AK6I31FmKL5v
         +S6w4wNWsPRCmm4FCgf//7Z9bqedZreuhl870Y/7Ih6Qos+W/pV8DnlNiwICQK9UlPVr
         skDAZ9saaKy0BjKlrKODLhzu2VLs0vY+TOF4iWkbeX4D2PEf/RWCUr0KogjuWEw6SsM+
         1hpeb7Qj7UAPBQr7D1L3vCyVLWwFYIDdv/eynowGPMcHyRle3Ajrpux+0Wad6fTBIEOz
         uecA4/1jf0YwmAh8nV05QmtOPxTVNjmEn3BVnJ3YhhIvUtEJH27KFGwnfisAfLhjn65B
         /BYg==
X-Forwarded-Encrypted: i=1; AL+hErENL7NUFiq+8cey9C17SbBbjZd7rmahsFNBdmwJ0gN1SkMSOYv3mDqRdGl4Jneb6h/HV7UGyZlb+q9GmfVINL+p@vger.kernel.org
X-Gm-Message-State: APuU4Z9kEHuuqCelWja+1nqRY50x6GTtPY/mLh4Tt/o8zvTM1aKQs+p2
	zynR5ADIX4IixMnJw1HkBd/6yMZaJ7fbmk79oYzplqA2DeoD1yW88jzAbYZ8Qs3fIwY7OX8nw26
	+8CHTeEf2iw==
X-Received: from dycui22.prod.google.com ([2002:a05:693c:6016:b0:386:9ad3:91d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8807:b0:369:5583:bf4c
 with SMTP id 5a478bee46e88-3856ff5bb62mr35427520eec.28.1796077231766; Mon, 30
 Nov 2026 14:20:31 -0800 (PST)
Date: Mon, 30 Nov 2026 14:20:03 -0800
In-Reply-To: <20261130222008.4189072-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130222008.4189072-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130222008.4189072-7-irogers@google.com>
Subject: [PATCH v3 06/11] perf jevents: Add --compress=lzma block compression backend
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add an 'lzma' block-indexed string compression backend to jevents.py
using Python's standard-library lzma module (imported lazily) to
compress each ~8 KiB string block independently as a raw LZMA2 stream
(FORMAT_RAW + FILTER_LZMA2, dict_size=64 KiB) decoded on demand via
liblzma's lzma_raw_buffer_decode() in pmu-events-string.c.

This provides random-access per-block string decompression indexed by
(block_id << 16) | sub_offset on builds where liblzma is enabled without
libzstd or zlib. On x86, --compress=lzma shrinks pmu-events-string.o
from ~6.90 MB to ~819 KB.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 86c3263ed750..008e6331f4e8 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -259,10 +259,54 @@ def _compress_blocks_zlib(blocks: Sequence[bytes]) -> Optional[CompressedStringO
   )
 
 
+def _compress_blocks_lzma(blocks: Sequence[bytes]) -> Optional[CompressedStringOutput]:
+  """Compress blocks using stdlib lzma raw LZMA2 streams."""
+  try:
+    lzma_mod = importlib.import_module('lzma')
+  except ImportError:
+    return None
+
+  dict_size = 1 << _BIG_C_STRING_BLOCK_SHIFT
+  filters = [{'id': lzma_mod.FILTER_LZMA2, 'preset': 6, 'dict_size': dict_size}]
+  compressed_blocks = [
+      lzma_mod.compress(block, format=lzma_mod.FORMAT_RAW, filters=filters)
+      for block in blocks
+  ]
+
+  decompress_fn = f"""static bool decompress_block(const unsigned char *src, uint32_t src_len,
+\t\t\t     char *dst, uint32_t dst_len)
+{{
+\tlzma_options_lzma opt = {{
+\t\t.dict_size = {dict_size}U,
+\t\t.preset_dict = NULL,
+\t\t.preset_dict_size = 0,
+\t}};
+\tconst lzma_filter filters[] = {{
+\t\t{{ .id = LZMA_FILTER_LZMA2, .options = &opt }},
+\t\t{{ .id = LZMA_VLI_UNKNOWN, .options = NULL }},
+\t}};
+\tsize_t in_pos = 0, out_pos = 0;
+\tlzma_ret ret;
+
+\tret = lzma_raw_buffer_decode(filters, NULL, src, &in_pos, src_len,
+\t\t\t\t     (uint8_t *)dst, &out_pos, dst_len);
+\treturn ret == LZMA_OK && in_pos == src_len && out_pos == dst_len;
+}}
+"""
+  return CompressedStringOutput(
+      name='lzma',
+      c_headers=['<lzma.h>'],
+      compressed_blocks=compressed_blocks,
+      extra_c_decls='',
+      decompress_c_fn=decompress_fn,
+  )
+
+
 _COMPRESS_BACKENDS: Dict[
     str, Optional[Callable[[Sequence[bytes]], Optional[CompressedStringOutput]]]
 ] = {
     'none': None,
+    'lzma': _compress_blocks_lzma,
     'zlib': _compress_blocks_zlib,
 }
 
-- 
2.56.1.839.g22a8290db9-goog

