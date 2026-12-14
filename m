Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260528;
	b=ApYCp0tUFsUdfhsHzCQ9KOpU8LbX1rj51A27TCZ9OXLlTKAl56+AjyIJsc6BDxXvDHMG
	 u4a7GK61U5d0DLQHqWTM3M3rD1/URihRH7PA8Gm7qBsQC+FKObVaKZiwNEgRKGfASzXDQ
	 dcOZxVg7bHs3Wk2HouBQPxghgFbJ11sQbAc5pe7NwWo9rG9FIG910azjwbMANEUhkq15K
	 gkcMcqLDQI/g1xEei1BKw0PcO/oPaq/r2LW7Dx70+RAZvQcE2eblTS0Ds2hpiU0Zm1z/A
	 oWGPIzAnZ2vhqU3Xyxs23aApveK7xzrEL2zzZb4yDhfg6c/Bx19Hu4ymF+Y/p74wZqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=p6cNgXZSACWXhGj+zDNUF3XVd/uWvbqZX0jGWmaTp7I=;
	b=KKdAqSg2k7bSDYS2rtfRVq4vRoIH/3eqxJ6IHp4iQ0dFT524dTODoMHl/yOTmKZ3fuqx
	 VCHc+fb2OvsyqX7gbwtBOhx426tMZWd2AoR0cBpTAa6JCoOTGJgXPn9sgmFBtdpcAGXGK
	 wMuj3GX5zcdo/fgZTZMmJ52BDGUd2kGTUYGoHZ4mBXp6kHwIFLu+doRgzNFPqo7ViYJan
	 LCqe5rJaNLODwMGesp5udPKfbUuby2RgBhahQo17boTy+aGIXb71UKP0Dtr0kew1OHA9c
	 BUorwnLUEbtlrmpkAsjMune5oub5+ZW2FbOj5t3semGpSjc3KZKsOXgACGFFe6mGCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1llaypu;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91160606A698
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91160606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1llaypu
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29813535e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260527; x=1797865327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6cNgXZSACWXhGj+zDNUF3XVd/uWvbqZX0jGWmaTp7I=;
        b=M1llaypu67EHABNsbPcbseqkJmi8lpZqHbymG+UsYj7RPpsVtF3dQi3OQAIzgJTNke
         IWSkYEpAHNvEofFXBVwUBo8SPp656orxwEsdE69eLRd+rIQX5hb/AYvgpZSndRBpJtd2
         Y9cX0uCwzPBk18ISr6/FD/yXr6/lori32lykLPLMs+eCwrDfkMI3dzR72comLBWnz4Ip
         s7AM1Y91bKXjm0G1F6EvFlqhX2Hp/fdnFC6qjsEztXnFiO6yY+w+2Iw4hsuBUbGtsTIV
         CYpJa1Qw7QrLNvEw9vd4am0wZ8q1pjPwEcu6JTRZPVGVlCbW5AZOQazgLFe4kVifs0ir
         MKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260527; x=1797865327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6cNgXZSACWXhGj+zDNUF3XVd/uWvbqZX0jGWmaTp7I=;
        b=DD7qFbueA3f7yscnpxdJITehUMUplegHJK2EXrCjJBobfbM4VcvKMK39z2XxeG4Ic5
         49QccPWtH4Dnn/grwiP9cOvB2i820wqaqDQ3kGCIJXRSsRB8Hc2+Deh6xKgAUD5nmts7
         KVMPfw3BZMivwtUiFtZojwWQSnr+AwwQbmdrHKpsWZ+L8gV5yYtL8qXudLLO3LuRtaZ0
         vgQijCLxGAgGx+Wyw9yNeUvoM2+swFn0gy/zZUlehKKfOUzDVhDznkaPMK3aLnD3Iy9y
         m9YkpofBn2573ApAiZU9VSw4ejFf3YJh4BEvVp3M/2NMtuxXPw+RQrev0BgfCvI8k8rh
         Zp2g==
X-Gm-Message-State: APuU4Z86XO+tKpYoo6zwpl/JMgPb5vY3iaqpEYIUlW658VlxsfJD36a2
	PfDV+/mq953pOmZonepU6JCa/3dYhHzUqywHtgexqQ7O5HFTRElmQfr7Ugi9eEvRoSG7Qz99peT
	mKRBH
X-Gm-Gg: AZFdTZfmqQ6YmENdUpV4ta5aRZtJcHTenWye2ZRDObn0Dp95JFo1Kb+xd4eSf9Me7kk
	I5xXz3s4K7EzdzJ3+nMW9+XGqYFwxeo+l+g4oT8Q/6lKOO/N53WyPIrgEQdjqUtT1WuKJHQ4YD1
	5DDQSBy7jhsgOCBBA8NI3mlTPKnU7E/NaQx4KfKQer9dhSMQIZS+pnoWrd8lgNyVrt1K1OjhVLk
	0qrPB4t85WbvcA1RE1Xy4JlLoTgx0MTQTbkXXn5m4dA2Mwj+GoY96YQXhvRSCO7OCJhBWlkvxCP
	yc9sr4WWcHuoL5OiMKVjgl2anqVD0OfQjwhGgN+DvWveogXlamJ+kR5Ho7eRJITT3Pr+lJo+G2t
	RHWAEZ7TNAJ1sMXmwz67pQU1zr2UsOypVGj3jIdHCaBKragHiyLGmfcbkkQFRsmxCWDlvxIKYey
	QxvJyrOHILcTW9dhJEE6KyNnVmtpZZK7rFt63zlXKh7VeWJEINXIPON00aIY911vcb6ZHjtzuSc
	lHVQNGiDgvcyRETcb7xUPDIEu9wmNfFfYMRPRmLQPsKDFIB92LEw44lQ+OW8sA1EdFlR9iGK0GU
	jenMG0TWlaATiotl+/ILPNxjJjHxkWbnK5S9PL5GIWfavvQ0zRUeyw==
X-Received: by 2002:a05:600c:83c3:b0:4bd:811d:582a with SMTP id 5b1f17b1804b1-4bd811d5c36mr67253775e9.25.1797260526896;
        Mon, 14 Dec 2026 07:02:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:06 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:08 +0000
Subject: [PATCH v3 03/36] perf cs-etm: Fix kcore argument in disassembly
 script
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
Message-Id: <20261214-james-coresight-jit-v3-3-ded477841da5@linaro.org>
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

The script documents passing perf.data/kcore_dir/kcore with -k, but
since it was ported to the perf module it passes that path to the
session as a vmlinux. Perf can't load kcore as a vmlinux, and setting a
vmlinux also stops the session from using the recording's kcore_dir.
Decoding then fails as soon as it reaches kernel code:

  CS ETM Trace: Missing DSO. Use 'perf archive' or debuginfod to export data from the traced system.
  CS ETM Trace: Debug data not found for address 0xffff8000803f893c in [kernel.kallsyms]

The CoreSight disassembly test only greps for a branch so it can still
pass on the few ranges that decode before the error.

When -k points to a kcore, only use it for objdump and don't pass it to
the session. Perf already decodes with the recording's kcore_dir, which
is how it worked before the script was ported.

Fixes: 279b402e5143 ("perf python: Port arm-cs-trace-disasm to perf module")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 7cf0af5d2780..c74f42837eb8 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -381,7 +381,10 @@ class TraceDisasm:
                 "sample": self.process_event,
                 "itrace": self.options.itrace,
             }
-            if self.options.vmlinux:
+            # Perf can't load kcore as a vmlinux, and it already decodes
+            # --kcore recordings with the recorded kcore, so only objdump
+            # needs it.
+            if self.options.vmlinux and path.basename(self.options.vmlinux) != "kcore":
                 session_kwargs["vmlinux"] = self.options.vmlinux
             try:
                 self.session = perf.session(perf.data(input_file), **session_kwargs)

-- 
2.43.0

