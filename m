Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919961;
	b=GYc8qh6phwopKNQyMO25BEyyWCvpICeem2flhIjHsUL8836SWW8yu8dtCelq2XOc575o
	 2PduD0zHrpJ9pDyISrp8GSc4I3MvYgxh6oAboHGAzzUhHrwnGFdSZBkJVirAkgZEtlaKi
	 fcZASsL5tnyrr+C8RD7MMwVJhjXG2k6/NfHtBf9uEtdIktJja+7qmRkwKEfr8Hr3IzKPf
	 /CeO24CIfR4b79rv9Wk+EHX/xmznwEIwwm32zMWjx7RTwsyfFcQ+1O3U2XGTl6QLcXTXy
	 BBezAS26ngD2WeYxai3FYA/8u1Yiv0t7cjNy2KOygMvQwNMCQTN5AzbmjAbVnJzhYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dht9B8wT9A8swn0YM+L2TzDERGXH+zegElTNoWQ6p9A=;
	b=bTJUlbumMkpyH9jIJ2N+hglddD1eyn6FtQnj7bsRadgod7VsJYjl6mGzIqgTjb3kNRLz
	 IMIkxpBUNE0trEDYYmMK6uI5cmfwnuRzyCHTLo9/6dq7cx9jPCQ1ZPJ3F45Nqhqi56CSb
	 VD2UQ+0F0tvGOXOFMX8dE7ONKVATyjAa5eSBOL2Bp9I4/PhNZ/I0p8uIIx7AB/0W3fefV
	 /E1gvTX85KbT6oyeenU1EJKjoUVNDw8JdgrGJoJf46bhzIoatwcvo5kwQxt+Vc+gXDrr0
	 y8JQmcDOH7JKIMjDM5YJ/RDAmHsMmteiEzhI9E/pmRw/0sE8lK5XI/ZEhw+5QxSa3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTOX+wc0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B627C606A33F
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B627C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTOX+wc0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so17741645e9.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919959; x=1797524759; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dht9B8wT9A8swn0YM+L2TzDERGXH+zegElTNoWQ6p9A=;
        b=XTOX+wc0A5pOnuWALkANr8+ibP9hfBMQVDZTaCLCkqLPqk/KWYLZmaVpjAVbQDW7Ye
         8v6rAveXvkA8glvx2Dj6HNqR2qJoeeQp0JXw72mnRohu8vR+9B97V01UtyASUG4TIpkb
         tolq5aYXhrXkJjq6oi6VmE4r6olJagrZSCdo/7VMchHqJ11bvui0qY3qSmqmJTOapVGW
         5T9ytf5KPpDJVn/2eblgOybg1x4E8gj+9RhSRwd/riebnbjH5ZEd0E8njfj89IG60s78
         LRGTLhkP72GvL/ExgsgGUgHC0GE36mZfOBOidmICdPLzM20A/Y6x3xovIGzT6mbKIO6x
         jNcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919959; x=1797524759;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dht9B8wT9A8swn0YM+L2TzDERGXH+zegElTNoWQ6p9A=;
        b=fP3X5QpOfWjNn0GYzGKpNMnG1VBoGgeHF2MPM2CQ8LJb+1NCsQwze1hlS4679FPWPz
         UZL3Mu5Gr2oxB88QgO2WRXZD1A/58O2ka36zNGVK06JCFDu5X1SdAPzDBFQOkz13AmU6
         gvshqH+QVX0mR+k8RIQ4dlgmVefK5SXN4rb2mwhS7zozr+PqS4d9OMGj4MpdgypvIqa9
         6VLJ2QBTY6eX7kmXZmpLfcq7TYxoy5HeENg22gJfuS07uIBTcIfTkHH3FV6ebfCrR7fU
         zEuMaCPcyOeLMzT2iZC8j7Xrau4TVwNtoWT94vL9UcT43weozhxq5avbIDNYQHyyFwjz
         Yy/A==
X-Gm-Message-State: APuU4Z+edYdfF2k0BqtlIlOqQ/sCfT5VNc3MXrDeNwkKhhIT7gZxMn6g
	hD3LVe2Ce5OSjgi5Lz0DsGUv3u8Lhy90WZPLGUNb4tYelOmT9MeuDeeeOJ20VC3d/mY=
X-Gm-Gg: AZFdTZfBox7iv2/q7Fn5l6ubalI3NSqfqOH44GLh8L1zooOpFHK+E5bgTiMlsIf3mfS
	ZtDekZPHELYLfLPNhnAkFoyREjjPOnFAKuKfx70jbZLWL77OhWoIFh0dGKfm+81j5x7fSsgmmF/
	QfwTCrwhYeZ2VpfFvl5QZd6EuMpKeiAedvbS3IXxe6RlEA1CG9X4QgBtbJRH2uzYLp9XTo8zgxC
	hLI1XVglpAbNdqKvPQ2uqmESef4ZxcY503JdBvYiBMtewzv2PjzKlWqwoRG9m7ynJMGjvWdZH0t
	2cRDJUhsIOwLk9fKt5qkD9W1R2pf0Rch9rTe0joSkQwjUOxInTjk1NVslX8/UKjZeSAuKSvrJsX
	aWRRX4popAuxWbc/k7qm1a+ATdWdiGB6QpX/bqFJcHkvcawx1D6j+nN1kI09O8UMhGTfhmH8fS/
	HWhBJHv7BfiJk0399csZpf1/Z/kRt0+PLPrfaMmjCdGGscECbf97/DFkzZFAgKsvhd6C6U+yL6z
	SOn0y9ViTBvVf57OTmRJYkzAl4eikYUmbgTtaLo544y+i8E2a1TwX2zWwdJRNwiIYTL9AvTG+gd
	H00zD7wcGBD0johrFWx5HWtaQUDh7jZycJ9gcPkEXfaSRPT0W7wH8g==
X-Received: by 2002:a05:600c:6218:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc0ed65db3mr112097165e9.32.1796919959013;
        Thu, 10 Dec 2026 08:25:59 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:58 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:23 +0000
Subject: [PATCH v2 03/35] perf cs-etm: Fix kcore argument in disassembly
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
Message-Id: <20261210-james-coresight-jit-v2-3-981dc795deb0@linaro.org>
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

The script documents passing perf.data/kcore_dir/kcore with -k, but
since it was ported to the perf module it passes that path to the
session as a vmlinux. Perf can't load kcore as a vmlinux, and setting a
vmlinux also stops the session from using the recording's kcore_dir.
Decoding then fails as soon as it reaches kernel code:

  CS ETM Trace: Missing DSO. Use 'perf archive' or debuginfod to export data from the traced system.
  CS ETM Trace: Debug data not found for address 0xffff8000803f893c in [kernel.kallsyms]

The CoreSight disassembly test only greps for a branch so it can still
pass on the few ranges that decode before the error.

When -k points to a kcore, pass the kallsyms next to it to the session
instead. Perf then loads the kcore alongside it, which is the same as
what happens automatically with the kcore_dir. Keep using the kcore
path for objdump.

Fixes: 279b402e5143 ("perf python: Port arm-cs-trace-disasm to perf module")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 7cf0af5d2780..cb1c7d320095 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -381,12 +381,18 @@ class TraceDisasm:
                 "sample": self.process_event,
                 "itrace": self.options.itrace,
             }
-            if self.options.vmlinux:
+            if self.options.vmlinux and path.basename(self.options.vmlinux) == "kcore":
+                # Perf can't load kcore as a vmlinux. Pass the kallsyms next
+                # to it instead and Perf will use the kcore for decoding.
+                session_kwargs["kallsyms"] = path.join(path.dirname(self.options.vmlinux),
+                                                       "kallsyms")
+            elif self.options.vmlinux:
                 session_kwargs["vmlinux"] = self.options.vmlinux
             try:
                 self.session = perf.session(perf.data(input_file), **session_kwargs)
             except TypeError:
                 session_kwargs.pop("vmlinux", None)
+                session_kwargs.pop("kallsyms", None)
                 self.session = perf.session(perf.data(input_file), **session_kwargs)
         except (OSError, ValueError, KeyError, RuntimeError, TypeError, AttributeError) as e:
             print(f"Error opening session: {e}", file=sys.stderr)

-- 
2.43.0

