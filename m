Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919966;
	b=wnehA6hIClPZnO/kB2126QJOzgriHLZAEyvPoBu6QeQrkN73X1oXtM6aRlw77NG74jg5
	 KXrCFxJU9s75uY0lclpLe7IU6t4YVi3KXXoTCzQGXl+Ybdq2qOlkxKVnpESPR7F4JBtg/
	 Xt7YI07Cf56SbMDhj+Jr+ZfC6Zaa+msadprn1qe01/jb2sXEeIB6b4p1mggHPcUvL+WBG
	 906NkxIa8+g+2t732KEbwOOnsCU15ghsf7NrjSxcushQwmy+IRIbFMHKowUSZsNdobcxQ
	 5kpcYgjpJM5hWo9rwGj/J94xv8xNoFC4IXQwxSSfElCOAe/xIQQLi2k1uBEFtdu+G8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
	b=QyEQIyL4+nxiTWauHFXwU7cR27IOB7i4Q5Bg6+8XjLcpi+vtgmzyk0F9dj9MwYtYDwct
	 Nqq6wyqcC2BGC1Jak/DzNO4FxjiTWfcs4coOkElEqE5Hchub/Gse26+u8RyKw3RPevWh/
	 zOK4q0OgwT7xvL+EyEaE9/W13Ymt1XJrdpu8aoQN1dFm7sJTFfRdi4ArBZ7alQ5rOqWec
	 dKw4gk4TJINRdBRQgmVFWD64wZtblkP5g6tIeO+AvN/UuGHcaHX5Z8Uh0lfyIr0j/rT1l
	 d70IGKgl2x5ZU4TvB4bFmZuFdV0sb6P1YSaN5Wc1tqIC/kxM2+2aWy3G4WjDa5gccvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjqFZOmt;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC10E606A6A1
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC10E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjqFZOmt
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so720247f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919964; x=1797524764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=AjqFZOmtjPGLUviuGA5Dr0YXsMEhblFq5IojOjyHxyc0g1KmeBLI7LJcv+dntY23po
         G+Nf065P336/1UJS1wQANG5VkcQMHRMaiWzO5ssst+MwyaIoebXfgHQEbT1i5myrfeJE
         uUK0IOwK2WuNF9wxfG62/peqzwX8HdxLYjNtSa0Eh2ByJTj0W/gsoAhi/q6UFqLqyK1p
         cu2lwZWMZ8I672Ty/l5C9j2ZsOD1JDCOwDZ7NDT3AgQ7aaxl9wC6sCU1x2ZPOkTQsrFR
         jodZ+ht8cM/oR9FWOCIKzHn3RXg42KieTV1saNh02PH424UhevhTLGX5U/+UoROURYsw
         6DxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919964; x=1797524764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=1CA/mDNoD/1qC6OrsFps3+xFVJeHn1pXJjclAVPQc/MK8HC0TDLwVnFcuXdhWOQCoH
         As6Ss9uClzVUuG4x1MZcDnF3dVEm34t6Y1caQgSCmKsjPLzMCCEoUl6iS5jUn8ZYf3Nh
         sUNjcDeuTTOrr+SFauMVs6ud9SLDGmJ3Q9QEjZ5KL7u5CB21VXmVKPlfpHWnLj5DrgsK
         Dd/Sy8ArZTR0uzkXoDmnFx1k4qgoVwepCokDJMjWH9DQgzHSYXgdvwudy+EEEPbmP4Kp
         8lnzLKHtbPcMcMBLSth+hOujzH0V7tdHRrAGLaP8rlT/iGRIWceSSEZ/V72JyB5grexA
         PNtA==
X-Gm-Message-State: AB4q+uH01NDZBbq+ZcaQ+vVNsjlM28JAVKObVL4ccWyHtSaQL6TgQnyC
	3N9OO8oEW+fZjsQN0FLWgH6ONu8AhCCOlyMwlL1sqNGxRuG0Z3++dxxkarbz9O3+wLc=
X-Gm-Gg: AZFdTZeHqPg8DjBszvPb4HhWmifgI4/Eqn7mbikHtCraSa+RY3yzaaQ3aQJEGWQA/Qi
	64bOjqbtVHkDdHMi77sGde3cfyfbIEkfXaW0KYg6+FlLMBZAMhNdWvGeB/zb0+KHMRdSAzd5+/6
	wsJnVMg4HjnNN61X5jYX00FdN8/mYf5hlEtBwq/YNUkgzSns+1/t92NkH3N2rUO7KHmr54y9Ncg
	2VcdCH58UpXnmRwjkUJQmD2A6yct7iLLwBOxEc44nTiFeLdxa5XWUszriffCyy02zR8r4Ven2Ga
	un0G8movwgBwffm6PzXgnfS+zXutt5tem/xRjyTL9yEt1cJwZOq9xhjjEO9eza16IfGgJnsXA8M
	P47VjgQxEi9dez5abxq+PMLh3pSMdJ02haI1LRG2twEvW6bL+QP3FnN7NlTtsK7zqvdbFPGx2mc
	FSSbFDRLfZvS505v0YF4xLoq//IeMfO3JRYSLM3aLLUo4IHGfhO7QqyKjwQWt7m5jJpjNTu+cZf
	7Ub1y0UGtiBy+IHPjvLA+8HAHToUAwat3o0hWX+bnoGnygvm+XXPCSqkKZSDxbc6e+QTiThKOCk
	e6QnCwqFEMK4Dk3aKDCm35ILIaelkNcuUl6i1yADyl5P6fvbrUvtgA==
X-Received: by 2002:a05:6000:1a86:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e04940bbd1mr11578720f8f.31.1796919963978;
        Thu, 10 Dec 2026 08:26:03 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:03 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:28 +0000
Subject: [PATCH v2 08/35] perf jit: Add name of clock in error message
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
Message-Id: <20261210-james-coresight-jit-v2-8-981dc795deb0@linaro.org>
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

Use the full name in the error message. This is also a valid form of -k
argument and says exactly what clock is needed rather than having to
work out how these numbers map to clock names.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/jitdump.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/jitdump.c b/tools/perf/util/jitdump.c
index 8232c58d1101..594bd74e4524 100644
--- a/tools/perf/util/jitdump.c
+++ b/tools/perf/util/jitdump.c
@@ -220,7 +220,7 @@ jit_open(struct jit_buf_desc *jd, const char *name)
 	 * validate event is using the correct clockid
 	 */
 	if (!jd->use_arch_timestamp && jit_validate_events(jd->session)) {
-		pr_err("error, jitted code must be sampled with perf record -k 1\n");
+		pr_err("error, jitted code must be sampled with perf record -k CLOCK_MONOTONIC\n");
 		goto error;
 	}
 

-- 
2.43.0

