Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260534;
	b=itbLcigIJzayR52/VAwo0iBjTa/7q9P2yXCFZqhiaQJ0kjX1oODSjPQR1Otf5MINIENG
	 HX2t8s+YVH3ou0Gk/cJG2fNMtnrhc5EqVpW7QzVDrpvkH8Sk170bfRw65b2lWZfWQtK5Z
	 NZ6Ta5zb3zoNmsYl8K4B1wsP4nR58HvrxUUEWxG8Dkb91J9MfbdA/n4Y4T0m0JYUuGuzl
	 j6KAx4Fg8t1z4d21xoA8OnpgJlYshGzFYzFssYFkkvEBDtu7jeDye9SO9l5Vkt9xnEm4C
	 +bEUcT3T0CmLUPqZzVh/ZXSGvvEQkOqdxcKgXN0sn9S7m8Drqrr6xUoZkgzvvZwjHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
	b=pdGKxmt2M9teK34fM2zQkPfoVgSuIYimkIKfF3LeZ3R+UVvfldqJa+arzdnbJbugjI/W
	 YHgDHSJYOBIZE8psPjaSQvtE1oXwUNFvIBcce3xhEEUEer+mYC5juscYhieJONlPe5M+6
	 k7Nx5uQa3E3G03YuSTs12X73+4griD9UEjMhNUcK1KyqU3N0LCsutsDRRoRcB5jg/nhYq
	 6pDfeK8N5U0FTgWaA+iQ6gXhGUe9tlVUUvQ+sxz9upyUPatpqzF937ooTTxmQccaofVDh
	 +yL6A9IQAB52t2BaL1wT/XiI2pFIUR33HPc0RSNJhG3NlEC9sqMXemW7E1kgwWIsmYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ib5s9LSR;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0B660A263F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0B660A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ib5s9LSR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29476685e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260532; x=1797865332; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=ib5s9LSR89CrwbqyMeNQSShe8ZnX71YZaqOSIqvde9uz93rtNIwDcwqqHgufvzcE5y
         ktweqU8v0hxIgH8GZ6CoKV9BBsG2Z9zXZXsJqStm37dXEOcrduBxXnQwifgyV4OY/Epw
         zRIiDicvJiMzjaqvo3z3X3j5HoKBBH0dX87o/UQevW/9I6moHMuiYJZSbWkXBZEUZXBb
         8NFz7l0IgpLw3KY+bNfvnRRM8pW3+92ixUUtJwzYMah8aX6pqx6M26zGK3hC+F6iQSLF
         CmOwDXqwgr2bCjWsCAMlE+IqLb1eY8/0C3qqwspMTP0kZZUDqbMl1sOkz/fGBxmYVkgv
         dmkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260532; x=1797865332;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=Y23QiAL8RgxtNaqCqmBU7UwwCuq3TKjzU88YQ1m8YqBHLbGX4FLtcXbpFqhsk+TAG8
         IOWDTXSzf2z+M2Ez6DfqEBUOyCRw7vF2pEZZvcpk1VQ7CJSxvW461vSxot/4DGZ3t4Jo
         AzmboMyuDFSmAm5CIjjvJ14Z9hKpaqqJbGC0LbkloNl97zVFMd0ChWMC1bP4P3IlNVIV
         MZZw83yMc6TviU9EOu4oQSQdA153iQl/3OC79NkmSeVI7PSm7uq8WcjxBGD/sgbGbtq0
         3gbDPR7aBcXRx9LmygOR7ozVbf7eGk6Rfh0MuShnK1zjp87wjGOrARyC1xnVFQROgU8i
         vArQ==
X-Gm-Message-State: APuU4Z+OfXAYwnxJi3fS/ZSyb74XDhVJjzXBUI9Dn9ff5CpdkO5AnhPD
	o4M8fvbVTepXVqaljzstBoKqt75jfPneLhU1bQSahnLEBb6Q+05/dLlJrzQCX6rOgyyq4FtvCzh
	jm8qQ
X-Gm-Gg: AZFdTZfmBVzkhDltSX+rdLk6HwJr4imtoKq6SWGymh/68iqH0GMmMqYTxDSWobj85CC
	T9HOlkF2c1wEI7rt69Yq8LMXyybyYRdUyVoQDIHpvAhZhL04pvxxWTmr2qosZNX7GBc6+RU5gPi
	FbRqDWU0OoFbmSkPSLKNA5Zz4cmgx+s9jJA+ptzYnCNSXT+WptLGRe52U7gOf4ny/sk+lB+GCwT
	FV7UURq80vxoTuwlKWTBMlx3bmBzr95NIwLITjlirPkEQOGLwZC3JJOCTJK3NQ+mJ2uTAVVyeHV
	dcL2Fi7DfWxmUSLsT5RHHGFhKQSuVuJd3AgVEL9e6tOTEYdowX6xeHVPJoCuCLljP2HZq9AT5ao
	MZxD71Uz4hAe+baBifLvI1ws5m3MuzX3U/KS5PiSmk7HZ8XXpH7dswI7VoAfi4p+kUP8ZTXrXCm
	207cM/8CKEJC1BrydbDdXbTYTqut7TZuqdWq3M/PvZ1tOb6B/oEaslDFYtN5WVww/nzJA6f8ETk
	E0OTSMUPzkNeGzYvYI4NhEdi6TBQGFeehitljWSb8JLZMmALdYfmcHupeQl6oKtPWxd9f2DWFol
	wA1I+Z61XO+sQQsC7yLNQyTYJ+gLBnEtQg==
X-Received: by 2002:a05:600c:4754:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bc368765f1mr117235885e9.16.1797260532189;
        Mon, 14 Dec 2026 07:02:12 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:11 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:13 +0000
Subject: [PATCH v3 08/36] perf jit: Add name of clock in error message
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
Message-Id: <20261214-james-coresight-jit-v3-8-ded477841da5@linaro.org>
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

