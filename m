Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260528;
	b=pCMOzlVqpCvejJeuzsAFI1fblAS3jdMK3ykJxj1Yp81vkkCnw0dDoAE3TLccqKxvE5X1
	 TRCOt8SNVvPbM/QqPuVBK0xUiUtD9LxIlxEP4UK8tKHc6dkXM6dntNFdLzzVK29n2ZA3P
	 yNOPZHNmQfZJsyoKOgzD03CEP4i3tZy0mi9emzDLaLdegAh7ws99La/91JLNK0papp9Wk
	 suZkXbsdHOLGDJDCzbZEPvBPMiU97LNLOiGHdKer3QOlB8nol14HctaSgAStyDCtRGTSx
	 nafKxkL306uqkGIZUeKt9FvbJ03yoHG22NbGLLpzOPwVXVxSQ5U8LSD+fZ3kwFV+Tww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
	b=h04c9LDHF8pjOSP69oi8yFwL9rysKVjjE8vFuV7CYjQ874BWlDVjp8EacaRBcrPXek0b
	 seKgKCAHm8UGyq5GWjbvMtd/LU3h8i50XsDTYAbvN+imQmeqjlYxLuVRfwct8eMa8xj2n
	 cKsA6O6NI4UrrnAFKYSBpOo0my+k2kQpfG5Noev7/tgqTF/mdWuyrMrx+n6CD+el/YAtO
	 /9K86oyDWUbr2nkc++PN1+OVVG6A9EFSrvlkLluCkwgVs44R2iMUGNsmcJO7DYBM/vlj1
	 yvetywrlycV1Nz65sPJ4D9H70/ERmOp16WlYN7GO9J+VZb0ILcCq5+lnIN5NBIcOmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="spTn2/Vs";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F5E606A68A
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F5E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=spTn2/Vs
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so14834995e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260526; x=1797865326; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=spTn2/VsaLI4i3WHTRrMBBabeBjLgn6dkfhkTRuc2570+DuQoLUSohdaCpmqgSBc4t
         +beqqETC/k0aObH5m6xnfljgiRBvy27anbMfdHjmtMdYTFRgU1cIQI8YfNtcrH8gIGL4
         fEdbJOXh3Uo7z8xFZV54krdbKLJ54mXsG5T1QANXcloHoWFuLizBnLgBrPrGmJT3C7jr
         8nr6uHAXtCdWCIL5mIrdMe/KsT3JC4ihux67W3TYfcXpzg98aU5PYl1PjEJ2DrIaB7eS
         ajVrqLM/Zo94yq3uQ2VSPJrQgmDvfTexA07Yx2bO4kWz/m93sfKhihOEFgMbhUDdHwSl
         EUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260526; x=1797865326;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=pGcIoo4dAPYvyudks3dchY/W2xAAGLAuRzCq70HfTQHyi25KXrG2aJrpTPkQdTbBQf
         gaBtG2w+X4k4gPk+972dSc/DcRq3CQkeSTVCTEwFyuqapp2akRfel2RH3+iabKUykQEt
         tCzdYUhsEXobK++3PSa3AwyLyreHrLQXxh6x5QdxP47mwalfXXOyso355kdhOmcxAvfB
         ZXTaS3Wz7qP+fE5knSadTfydDPbSDLAWnAjjADfZmvEpgknCHtfQ5cdIYAKkuNoxzyYj
         ++904iO4nGcyDe/xPaPiJV8JNXfW4Eea6zmAJ8+jzMo5mQtYixe1nASVRg/M8Dxqrht6
         pDFQ==
X-Gm-Message-State: APuU4Z99XNQwYtGSWZuJZqrXnVgtLoFFECyqmr4/N1zJw5Eaj450jknu
	xfo5OUVz4NTmz4KivzqN/4ZHWMPEUYeIzxMMD0kuSZR9xhq1h/iLnnteFOEjPwTC6kZur61PaCI
	yl/T9
X-Gm-Gg: AZFdTZdW3qECnWZ5CGfzSgVezBcLw1qCkbjEkg5VyJQasvRB+b0knbotxKz74K3OfEE
	E9138TquU1Cpql+fmUtqXdmfbwZJMZqJfRwOSRnheniNBmb5scrVtmvCwE5QErPHTSYpkC56OLw
	uqMsG7++KtK6WQG8o0GHIqQG3OPA2rY6j5f5nK6R7Mt25ePqCFLKSTKqH9H8MbXYN99Q0WYT88H
	hRClWdz4zwL+yBI26rLmCMvOd1h5FOsy93r8RRK31KavEGNb1exZiLun1oeXugG+IjFEMqm6inW
	uBVBhGnGfE+NuTwvppVbUI5QcdYs7sOeBkQTagpq5SOTie/5Yt7zYq6vVNoTbU9xTgZoD0phWd2
	ZMQRYdtGTO5dso07IoMGP+BKtzpDzVw5Sy294PJSpW1vYLw0n9/eigp+9VqA+2JZMl5zWOUBklL
	rOqRD+Pk5MhnGluKWv1Hbk3YlboZF25yDPrVdE7LVopJrD7MAiEost4nscm9X+02+xFGeSnPbOr
	wwzkDIKWxxKTHodhkTwLfaT8sJGosf1/WD9EXvKvopHJSaJa+VkvDX5F42yv7FZ1U2ovYdkSqoL
	OXwvSh/yewm0WJO1jd+eXWrhZ0hyX3Hh
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr116461465e9.3.1797260525750;
        Mon, 14 Dec 2026 07:02:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:07 +0000
Subject: [PATCH v3 02/36] perf libdw: Don't look up the module by ELF
 address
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
Message-Id: <20261214-james-coresight-jit-v3-2-ded477841da5@linaro.org>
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

libdw__addr2line() finds the module with dwfl_addrmodule() using the ELF
address. However, libdw reports modules loaded from disk at a fixed bias
of 0x10000, so any ELF address below that isn't considered to be in the
module. This means that source lines for very small binaries and JIT
files can't be found by libdw.

This used to be hidden by falling back to the next addr2line style, but
now missing information stops the fallback since commit (62d7cdc8d587
"perf libdw: Optimize fallback logic for missing DWARF"). So perf script
fails to show source line for these addresses.

Perf creates a separate Dwfl session for each DSO and only loads that
DSO's file into it, so take the session's only module instead of looking
it up by address to fix the issue.

Fixes: 88c51002d06f ("perf addr2line: Add a libdw implementation")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/libdw.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/libdw.c b/tools/perf/util/libdw.c
index 90767361f485..4f472ff9f1bf 100644
--- a/tools/perf/util/libdw.c
+++ b/tools/perf/util/libdw.c
@@ -164,6 +164,14 @@ static int libdw_a2l_cb(Dwarf_Die *die, void *_args)
 	return DWARF_CB_ABORT;
 }
 
+static int libdw__get_module(Dwfl_Module *mod, void **userdata __maybe_unused,
+			     const char *name __maybe_unused,
+			     Dwarf_Addr base __maybe_unused, void *arg)
+{
+	*(Dwfl_Module **)arg = mod;
+	return DWARF_CB_ABORT;
+}
+
 int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		     struct dso *dso, bool unwind_inlines,
 		     struct inline_node *node, struct symbol *sym)
@@ -188,7 +196,13 @@ int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		goto out;
 	}
 
-	mod = dwfl_addrmodule(dwfl, addr);
+	/*
+	 * The session only contains this DSO, but libdw places offline modules
+	 * away from address 0. Take the module directly rather than looking it
+	 * up by an ELF address, which isn't a module address.
+	 */
+	mod = NULL;
+	dwfl_getmodules(dwfl, libdw__get_module, &mod, 0);
 	if (!mod) {
 		ret = 0;
 		goto out;

-- 
2.43.0

