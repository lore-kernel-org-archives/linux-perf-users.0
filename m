Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260529;
	b=W0FLcv48ixPlCyerfLwctNNnIITRnhC7SSacfywTd2RD13RWt1u9nnaCpbf0/lo/PC5a
	 QgJGueOJ1DgODbFMhhFwIh52vq0qZq53rsvVPW+D/Rlkk+MWB/5BqhPXwl8dFSSqnMCBe
	 NjF+n1voFOoLcMYbXb6jQTy7q20cvc1iByJurUUSQaxon9AdxBTUKycp69vuKcuvBjpdw
	 VO6NoVDcIli2zxDQ4imORGVpOdqt3mRdPBhJ6RqhoUFMjBnseVlMLUz8KXwqKxbtaHN2T
	 zwpuW108/ZgT6p8lqC0Tuu2kGoLXM+cZRwR3J5oN5mRzKS70Jht8uukHV84wMxgp4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=PVoPT7m0nDpfolvA42Q4lUP/tawHFelgWyzWUE2nmE4=;
	b=vNaiktZyEWGcunxJFwIo1D+9xpIXbxRwJhzdPrK9WIOxiMcTOXKqza2aqSmFMh+8JsJq
	 SjkxeZcIWGc/k6NMYtQ+5NSPS5ge7yCEnVUG5qJxI0SF+ZqB0Tt6TSo1Y28V0SzLRIPT5
	 EFgTrTM4t9SUuF3k174Mn2VC1jf/bB4BI1QJAzP8PgXJJGr8e45tncmEkSvIXkQ2EyOdG
	 rPRcYgOvymNT9gnXLudlFfM1PXpsVtGbXdPs7yalCa6EckUxyauFa0K8sQW0ZZLKE60kE
	 KLDmSNX5Q3k4/Q+G2SCLp037Jbbizrqi5D55dymgzpAPCIMcVEdIQ7BzmerV5qWNwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zUHrqF6J;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91475606A698
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91475606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zUHrqF6J
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso3050545e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260528; x=1797865328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVoPT7m0nDpfolvA42Q4lUP/tawHFelgWyzWUE2nmE4=;
        b=zUHrqF6J/q3IMIJAi4vCylIsTKaIZffkQVm2GAfwbTkvA9QrsKUY9RND/YaSgMmoCE
         O3Wj38njZlkqwWR2k+UF5WD8kC1EwjTfZoTDXx8T2XHGCxFCXd1Su30nI7xYZNkNoD9O
         yHSQfMlQEej1R0DBaU8dw4aVRSQIxLAnSZVsdRKeZdAjYPwwEa56omM+bXZs2w0TKf31
         bCJqvQMZo6T2bxlLlP/l0lV2QpgSNxqJCHJ/2v0M2Gp84+If2LLDK0OZz/LEzYKg6qYi
         tRP9hLrNHenAKvCcoLDDduQkApAmL8+zzYTePh8E1phkxixIL7pMgSTuRhkWKigNT96h
         fJ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260528; x=1797865328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PVoPT7m0nDpfolvA42Q4lUP/tawHFelgWyzWUE2nmE4=;
        b=Q2AJDjbbAqX+qLs6FatnELW6AsiQMHiombckqiAMki0dAMceo99w3g5Ln9KPCfqjG3
         J0/Nc6ea+2YZ0WkbQeVzSSrm8JVriD566kphH8Rnc4PxRmBzqFRWJCewP66/8gNUVjGV
         hUPOKOsB37zFgPOW4seX77340HqKPOaz4sIaRHuQqTXI2RQfwtYU2xVZDxmzn/T6mPRo
         Eo9/9wuOM6diqQMAME0UrFug+F5Eyg6SazTnxjcC/q+BN3Tm1USVc/QO6zC1RKRKVifB
         kP77YlYX7OEw0W/v0wlqCTSfnKnp6Jv0uVZG4T0KdZBnY4AJhY31MH9Gt/an3p7RLiZX
         Hc1A==
X-Gm-Message-State: APuU4Z9/9Oi7TpQDISdxNTIe2F80G9z+oT70vBM4+i8SuK0i3xMy8bTC
	AiISswuZCj2FDPJceQLSBDGw8tDqq5zItPIDL49ZU0oC2SI/zUaw8iWXjYxIT2rPBcvfsO1rTzh
	1Qi8X
X-Gm-Gg: AZFdTZdzjiZAUvkL+STGAONxLMeGDcpCDj5wtjUqBM/9GxAXW1L98AeCiaG1gPoQAW5
	BV37z1XkBCCh+BM9iHz7Vvl9Gw2e1fLfCNkiw52gnD6uB3JVeU9OEK759lX9SPi7JsMwap0DlzK
	ZwT+qrKybSxqv4Pm+syJj0m0/Nve6j18JuybbHBZsXxp7GtJjZ3aZdJLEta545sRCkQq6ry8Q7f
	w97iLzJhh8bYfYdBLmwI8yNWtVkx5zxnC/Sis3zVQZYC7ecFgT9yw20r5HcYST4pDblAZJKIiRn
	GEfli6R52o8w117dFZRRZdDHsD7ZHciY+6VJiI3xejWyNH6+5bl6AFMeD8eAGeoA6WcYHZX2bqA
	3aGYf7xXlfeiszvejqTxblf2pX8VR/nYozknDTTjAnXNgTj8N6VQQRBwPEYc3R/H8epg1teGGxT
	JUGTw0Fcndeh/4bnW0aj0A5ZdVkBLBjLTQcLX/4maV4KU38qxRuKHCWKQa89zm2ORrFRWBrBG8L
	d6yiRSMXfJBhF1zUTFrOnnqMws3PMyx3bQfYr2PjjHl+JeoFdJ+Z86ioF66rueoVKJU6fm0dgBN
	hGUc0BeiOv5G+gUGl/Pop9MqY+ipcDI0
X-Received: by 2002:a05:600d:82d3:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc3686ef7dmr124823615e9.5.1797260527941;
        Mon, 14 Dec 2026 07:02:07 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:07 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:09 +0000
Subject: [PATCH v3 04/36] perf cs-etm: Disassemble from the same kcore that
 Perf decoded with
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
Message-Id: <20261214-james-coresight-jit-v3-4-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

When a recording was made with --kcore, Perf decodes using
perf.data/kcore_dir/kcore, but get_dso_file_path() in the disassembly
script ignores it and uses a vmlinux from the build-id cache or the
standard vmlinux paths. Fix it by using the kernel DSO's path when Perf
loaded a file for it, which is the kcore for a --kcore recording.

The test already used --kcore, and now that this works automatically,
drop the unnecessary -k from the perf script part of the test. Also
update the script's usage documentation to remove it.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py                      | 9 +++++++--
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index c74f42837eb8..edc375b97c98 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -28,8 +28,9 @@ Output disassembly with objdump and auto detect vmlinux
 Output disassembly with llvm-objdump:
  perf script arm-cs-trace-disasm -- -d llvm-objdump-11 -k path/to/vmlinux
 
-Output accurate disassembly by passing kcore to script:
- perf script arm-cs-trace-disasm -- -d -k perf.data/kcore_dir/kcore
+Output accurate disassembly of a --kcore recording (the recorded
+kcore is used automatically):
+ perf script arm-cs-trace-disasm -- -d
 
 Output only source line and symbols:
  perf script arm-cs-trace-disasm
@@ -105,6 +106,10 @@ def get_dso_file_path(dso_name: str, dso_build_id: str, vmlinux: Optional[str])
             or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcore")):
         if vmlinux:
             return vmlinux
+        # Use the same file that Perf loaded for decoding, e.g. the recorded
+        # kcore. The name is only a path once Perf has loaded a file for it.
+        if os.path.isfile(dso_name) and os.access(dso_name, os.R_OK):
+            return dso_name
         if dso_build_id and dso_build_id != "[unknown]" and len(dso_build_id) > 2:
             bid_candidate = os.path.join(
                 buildid_dir, ".build-id", dso_build_id[:2], dso_build_id[2:], "elf"
diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index 404317c2b96f..bd207507da30 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -50,7 +50,7 @@ if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
 	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,128K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
-		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
+		-d --stop-sample=6 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
 	echo "Found kernel branches"
 else

-- 
2.43.0

