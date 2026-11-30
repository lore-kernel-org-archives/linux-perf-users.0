Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043380;
	b=K+HG1+lN1t4JthUT2TSPx2obIoPPOczFcHZcd2rtAhdRh+lmKFThmZ8znKkKvSuMk7zC
	 dI9qioP/3YVt/eoF7PGFXEtE7/7y35q0iAnyeWNn3gdBqxwDTy+qiZ5lKvCefJQk1jA2n
	 NPjqRTUG9FJrjF2gAVLiuxro7XnJ1P1qW912JFnkhBMFcgfx3OYqHuf4H+oSc2BZ+auT+
	 JAzc8CwXqzjZICX7/K5bDwPCJiaRXjAFfy/RfQ7UK/RNDlNcCxCpEbW2GHE07vzm4poLA
	 uagukvYOjf5VVUgMPw177C7v78RyFXfD8KNz23wTnSIpuC2UyTMSs7pTBaZxQaB656Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
	b=WevfKUx3fkQZtIexTz8+Y37Y5kqtjgPai7pT6oi6JZWWqj8fzLWMEgqNCeIf2hn7+vpf
	 Egs04NAMTdGLDVmNxRAdbFpKrZ6wGdQncn0+XrYfU669muK0MRdvBXGo4bFaSIO3on5E+
	 AVKv53uJ5vJ5dQmIi7cyjA85w38YjBnKcumMbo5J7TNOORm9HF3Pf1RWQnoQ8YgfOTrKp
	 YqZowvCYDRPQfwdLnmrFA2FXFLJVAbHM7Kr0p811PCkv9dVDECL5tryAgF46Gj/xdXvhR
	 n/zn2gIThbtMUTStfEgflB8fhoKsEiam5Jrzafjh1kQ632/CfGWszZCUe/pVqPftfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9zpfd32;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A1460A380E
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A1460A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9zpfd32
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8968757f8f.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043379; x=1796648179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
        b=u9zpfd32NVvCxIaNEzlKfJN2jDvw0YZLAhAU8d7Hh1JR0DsoEIQwdhgqfb+J267bBe
         S3jnQKpqwUYV3ihG6IEKG6p/fruW4hUDa9ek3i987vCQyxTALd55p3sWP8G85gr6mKw7
         itYHz+APnsfsEKXo+vG8UjP00w4b+uWXHocOOyE2e0KaX/Gm8BjG/5LdY+sgUY/cq3II
         nJkiqnpFeP/Ub+8f1ViNQYeoH4ecmJ+7+Yw5Lng13+Ea1oi/3D1JjyDl2myVbl5PZSBg
         rE+DtkxCSTavpD/WtNaum5YUQPkmJqT2KEwlZWWf/7L6JfnCF2Wd5jnEmMvt/pDpqwer
         tmOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043379; x=1796648179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
        b=elR21ts3IXmdvxu7hGMsZeGh0fDe60uk+2+qKtMKHUUdQ4IyN2/qAp+vqamE/CG9PU
         Nbh6gO21bK5kzi2CpEOgzb0hn5H2cDKVk8nnlwOlehoJuH316N5DOOiHzERQMksXs5Q/
         5hO4EN9tv5IMv8KmGmMsigfkIWwSHRFhFc3WoGzFCzb/ZcdB+kj+Lwnrsj3LjhSgS8MG
         rNw+50CUmPfIxi1WKJoQk/A93UwEKhhFgUhsKEFh8hmyPXZiuon/oy7o2GSrpnY6M9z+
         HOD7Q4oqu6DrGzbXFbO0t9lQOu69OGgs/cJBDY43S/hLpOfR02CZLoSHhUoVggNex4GZ
         t6yg==
X-Forwarded-Encrypted: i=1; AL+hErEKgZp9ld3llJkC6z092kx0i9gyKgePmVRRDXphZ5d1vebCFSW43xUsd0OY2n0fnIBX9G2QSOUlKEd9TzkQBQJm@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ns+nhANsBtcJ/62RLdYc/OreE/uwaUbdDUD7DxtusbJXwkxO5
	8wnongwSodh9iAzAws/s8tZt3EBk8/YVUmA5zUW5niM4CuHwZymLSbdAy8jc+/tYgRI=
X-Gm-Gg: AZFdTZefHO4dP3uJOs+75IBTBUX8VM52hJLIOPZT9WPqcREJ29kk2dTE9r73rO4lmVA
	3P8fd40P8YNUylQhZAkCuGdhjaPzDtkjtXlkwU72xobeGaHEg8qBrPLc3eK1ZBAuKKnHdrRBQwK
	Mv0Cob+uFGa1JmWMppJEC6tCUIXzm6M+Qg42Aq3U1IESXERTjt0mfx8SOJaefs3RWjm8QQrGRYZ
	UT9c5jXDiDU5JQvZEQc1srohHvgfwL498QqNhPYjr8uZ02Tsk9CA7T9QyptTKcUw4PGpKxZ2S7O
	oeoIzU+gA9l+I1mRyXNe1fVCOHTMIEuijL9m9CeSC5v75N6sRawUpfksCR2wP9z1XZhHClBydDZ
	QI8HZYJaFnOKAnaVmSt57CIZhOtcC3H0aEEYKfRkr2peW0nx0EjN9pch/aTJZ8hoJ9G7vJeQ6Jo
	r831ISvcFweWc4xLSEbL5bOoWG7evxBze/nVV8FVxrWZS226RUfVedSn+b3LMy9013aFdtEFb2k
	XyOFTTLNbSmepfIy0QLiGAqm6MDd5v7v8LPHBovZZQHxOKA+nhczU7HN4b5UPHfI3kLyI2eM8F0
	kdNwBU3Kvfrz+0ysBASH/EPkX4z1amJb
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr656669725e9.3.1796043378957;
        Mon, 30 Nov 2026 04:56:18 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:18 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:28 +0000
Subject: [PATCH v5 16/19] perf test: Allow infinite named_thread loops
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-16-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

The following test will want this to run forever, so add support by
treating 0 loops as infinite.

Convert i and named_threads_work to be unsigned to avoid undefined
signed overflow behavior in infinite loop mode.

Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/Documentation/perf-test.txt     | 2 +-
 tools/perf/tests/workloads/named_threads.c | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Documentation/perf-test.txt b/tools/perf/Documentation/perf-test.txt
index ca58f8d6298f..b5ad77873807 100644
--- a/tools/perf/Documentation/perf-test.txt
+++ b/tools/perf/Documentation/perf-test.txt
@@ -108,7 +108,7 @@ OPTIONS
 		nrloops: brstack, context_switch_loop
 
 	'named_threads' accepts the number of threads and the number of loops to
-	do in each thread.
+	do in each thread. Use 0 for an infinite loop.
 
 	The datasym, landlock, deterministic and callchain workloads don't accept
 	any.
diff --git a/tools/perf/tests/workloads/named_threads.c b/tools/perf/tests/workloads/named_threads.c
index d051d41a3cfe..6672c2f77684 100644
--- a/tools/perf/tests/workloads/named_threads.c
+++ b/tools/perf/tests/workloads/named_threads.c
@@ -11,7 +11,7 @@
 #define MAX_THREADS 25
 
 static int iterations = 500;
-int named_threads_work = 1234;
+unsigned int named_threads_work = 1234;
 
 typedef void *(*thread_fn_t)(void *);
 
@@ -19,7 +19,8 @@ typedef void *(*thread_fn_t)(void *);
 noinline void *named_threads_thread##n(void *arg __maybe_unused)	\
 {									\
 	pthread_setname_np(pthread_self(), "thread" #n);		\
-	for (int i = 0; i < iterations; i++)				\
+	for (unsigned int i = 0;					\
+	     i < (unsigned int) iterations || iterations == 0; i++)	\
 		named_threads_work += 3;				\
 									\
 	return NULL;							\
@@ -65,7 +66,7 @@ static thread_fn_t thread_fns[MAX_THREADS] = {
 
 /*
  * Creates argv[0] threads that run a unique function named "thread[x]" which performs
- * a multiplication in a loop for argv[1] loops.
+ * a multiplication in a loop for argv[1] loops (use 0 for infinite loop).
  */
 static int named_threads(int argc, const char **argv)
 {

-- 
2.43.0

