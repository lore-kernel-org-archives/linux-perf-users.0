Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919962;
	b=SCcC7PAZNn7vQoohtaZLvz43DIFQHZYzjZDTRPb6BN/svJsbZ57D5ttPf64Q42FliRHX
	 lx7qo2Dc1WIpWcC0cT6vpvgCm2p/iwDU9bv4lEqilXRMQQTDkLBnh4SiNLWvG+cez0tA/
	 4yTr3Ir2vWX0wOjmyqWj7+75P3lfyUZ6QmECmXd82bMtS1bBg+r4u7BnMsfUyJu1Scn1r
	 yqOgr2R5z7nZeOMm+Q0GJ0m4vLVpbSTDFeCXy0B/DzQyM5l8ZsHIu2aTQCJY+uLA2BK3T
	 UzMfeQAFTsgqehl83sulS2oNhOGAtL9KWz4J0qxM0b1tjUbdW3WvlB640QUGv8OybGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yKj+lm/FXwCe4HwWyxvyWTUJhzwQt+ZyPcntR9r20l4=;
	b=JUnQJtctBXPqxHtHBE0Zq/qBfttKg/yc1t/YwAo4D7g82F15ezHHa2++LP9jB64rPVa4
	 tklQjHYcPtTMhtSE+6nwFgZCJf03evnSrx4Iq6Od8VRTs4izT0qUeCxTLhgt5Je9lSnYj
	 Lk+G8ihmQk/ks5xVqRdJhSW/1f2XxpogCdwMSzWDviI8m2wVTvtjXKeQpEMkZqcfEzXp/
	 t+sRrXcLW8v2rmQjOcacWAlrR9ahcSTTxitavuqYcKam2wEat2QfQL99ioQRM1KvUd1Z5
	 eiOTBO1oEUvlC9Ukjf8ZJYiN+Xdrv5emDepVizBUvKZiXMvTrwEO8eOh3r2+5h2fZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0fWyudf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21C6606A69B
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21C6606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0fWyudf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1472901f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919960; x=1797524760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKj+lm/FXwCe4HwWyxvyWTUJhzwQt+ZyPcntR9r20l4=;
        b=d0fWyudfAXDJERusbM7hat3N05GfqEAZs5lBiJ/d2M4Kprd24rIeHr6/KG41OATxQY
         Ho1I7DwwyBuM2dZN4FrizQKDpVF+rY+vCWdJiZXZO1Y5VFnaQEWKX5nbZR/8aUC03T7/
         JHe+C0EXSyEBIEI7Vm9OOb1URZPfuat8TjSDbi42DTWrmQgmsKQ+bIyG/wM6YTmizm4e
         L8H53zN5okwrDBalbr5TEa48BHj4DRkZ5trZSXCyI9HKQ1G7kilVKSJEr1khq4Oz99Tc
         RT2qYPedXdbRCJqrPxj6JeC0YaY2ea0Ncchi23Gfg/gl0SiN+5zxaobd+xN3kxBQZnbH
         lMUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919960; x=1797524760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKj+lm/FXwCe4HwWyxvyWTUJhzwQt+ZyPcntR9r20l4=;
        b=tSHQnC1glZETjnSndSRgWLOmM+CHR4gaQnHLGn7UNLe1Y/LFEj8PiM5BRc0tYu4yzx
         Oy5XDC6cjeig/lrbXGmg6R78Y9e9xJyZzkpQRIBbRoUSeYod6DqQjMZ/3GUqlgh7nwjR
         HoIvJFhnM9mpQV4VpR960fGbB259xSAPlWetBAUEJ3zZSr4Cetq7ZQGyJKbJ28mWlXFz
         4bdukx3VVHIASxVMSFs3ycg1QqAiANAazKK4BbQThsitP7woU91UzSsyxG9xQ8AHMKwW
         Eys+kTbfu2qkOLo5nHK6+uU2ePk7ZRyXwiETXmNg0RQEe5H8vaG6sKA2Cas85olQYqi/
         tvsA==
X-Gm-Message-State: AB4q+uFd8QJLFzsEcpuFCia2Z17WrgNEb5tgxmXwD++33Dlqc9YxMUsy
	WsHId0qIfoHuoOf5eFbwl0S9olxxm9XttcDZnjN2FPzjHMrpDAYu0ekE4hKBdKdi4mQ=
X-Gm-Gg: AZFdTZcdddQLoOLapUW+YEv5a2Tkt8BfHVB764vl1Foh6d0vbr2nwdUxkzO1A9t60Uv
	irsqiNv+sFIso84ti9uSQfxYiL6nqz/vMxWg6phOWyojUWebVsGh0uGEHHpEsacBFBgVmpPcsjf
	xiaUcXRwIkAECcsnFGYy35KDQrMKTlLyisy/Ci4BaxgRMiUSMIZqxoVypx0q81+VkTrOKdQU5bI
	hd9wJRZEmZ/sgVYIdp25ABnEQ370HXz3xGvTFe7YUQvpeg0LdqNfATHOBpsJpTPAeI88RKYZig4
	EvVO29XgZ1NXJTu+vV4myGSoJeqv7eKtv5oKHnGM+PGa2hmdgJqUDdWXbRs1koOXqkEL0BOonjh
	UabQbkMxSJnW3d+ihrzd3/QafgAJ5mV4YX9CNsOHQner/yWslE5Xo9BAqPhzZe//aTTqcukTkan
	tR4LQu8GD5gGfT1tsw3RB/MIWCypAxwRKZ9vzjwsTdSKTXnBylfln3tdDiK969Pcq1VZSCz3vhx
	XrAvH4bQ5/p19J+8d1cDEaarrgfCGe5USii4whJcU8qmi8PHkA7LGtKuuH5Rga8VaE/ME7atAr4
	NyGQsV11qvgXFLSea5un7bZhCRUelS7l
X-Received: by 2002:a05:6000:4411:b0:4d3:8d53:3309 with SMTP id ffacd0b85a97d-4e0483c315bmr8442616f8f.31.1796919960006;
        Thu, 10 Dec 2026 08:26:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:59 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:24 +0000
Subject: [PATCH v2 04/35] perf cs-etm: Disassemble from the same kcore that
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
Message-Id: <20261210-james-coresight-jit-v2-4-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
standard vmlinux paths. Fix it by using the dso path when it's a kcore
recording.

The test already used --kcore, and now that this works automatically,
drop the unnecessary -k from the perf script part of the test. Also
update the script's usage documentation to remove it.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py                      | 8 ++++++--
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index cb1c7d320095..fee2ca6e22c4 100755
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
@@ -105,6 +106,9 @@ def get_dso_file_path(dso_name: str, dso_build_id: str, vmlinux: Optional[str])
             or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcore")):
         if vmlinux:
             return vmlinux
+        # Perf already loaded the recorded kcore, use the same file
+        if dso_name.endswith("/kcore") and os.access(dso_name, os.R_OK):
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

