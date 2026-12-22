Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962639;
	b=zngfSRDcs9Ew3GP446aMEhdMlzUq6j1Zi9v+6hewXpISuI7rjDvMM5cV2iv1bFMuRver
	 BRj+1/g5k76qph6h26WqzJWWIpoG5e+SSZwT+TuVB2wacFRfZ2BhjnV3f5gA8J8FHQsMA
	 D+gSwx+iNaIXlnlJq4fVHhGZl68imDDLp/vZn7JWyYtGz2gOryzXTBsiX9/oswOWPgt8l
	 aKDkZAxUcz7zPoO7rXaP1v0YgRQz3R1HNali+FfUv4J/s7FcNIWEtUfq3b7FE67D5t4G+
	 6kQVEPrT3Mj0dPd0I2+UZeQvgrCxU5s4OixcHocuvGVti4oXak+kAU7xoEtvlYeKj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=oMvRkp/u15thqNsJBWP7LccrfIOOZvshsedhUFEm3VU=;
	b=CmXc3dPIUvPWWkD5gC8V0X6XB9tKBqDKutJjQ5FpBdPD3J9cIRY4TU/zxIgMVlo0CxXj
	 L+4YpGl/cVqOEiy12+8ioK58MEQfu4zF9BwO5Bgie7fG+lWLpPxJM9F1EBisRTYDym5fp
	 JR+lJDA29bztO4NrTZcFnyUakZHlUpQk3+oC6YA3sKSSYTX+WLfWi6fwpbucB7QyAcMb3
	 s5s1HgsgHKzp1TT/PM2hEuazkuxkUiJhTZ2y/tbrh//TUAMVCBEsGEFMYn2/CNDb+QSJa
	 /9HxWpJ9CemgR94ryW1l+MTJHKRUqinoTIUMKfwsCqPgelsblbzgXX3KtwLMdD6YrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLcgJUB+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472BC606A68C
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472BC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLcgJUB+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38acbc73b74so1363351eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962638; x=1798567438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oMvRkp/u15thqNsJBWP7LccrfIOOZvshsedhUFEm3VU=;
        b=QLcgJUB+RnrX+1lcMVf212SkCugWxW7LRqm6ZBXG+PoelB8dIguIp2KcZPzWFKq+3S
         IGzrokXCyfGynERM33SelxQe3mesmM9p8OT9XEtuttKR5inbgQC7KjBBDmIuruSbiPdG
         I/+ROhF23x8RjVBL+u/oQy9337EXeA3TxDjGH5N0HHCfpEs5kAfqOaHKNHMczXsBEgYX
         NiyS0j4SK23iC5a4+yjYHY9ad8zI5RG1mfrFC/53FWXRyY+A7Ew6IuKzelRaqV5HQSpX
         LzNBlY9WbnRY/m+C25qy6zGveuPe8ipoQhCPtMC2mh/gMKXxs9ia5HioPNKMvZnhzc9y
         JF7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962638; x=1798567438;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMvRkp/u15thqNsJBWP7LccrfIOOZvshsedhUFEm3VU=;
        b=i+fMP7DIMs7Q1D+lkv+0wP/mE2oWGuAbzuyXKJRnefL6Ja8H/oo2uOYxMYJNnZrx5z
         iqMUA1/Lm6foBYbt5EjjlAWriU5VqXNIJVP3kw0VKZWuHdm8HRzEUNEpWGybzlrnaeh5
         TtunwgQUFWeohA3QfN9AZw8noIyQ3NFyEIq9kIdE/9sbWVBHMYxYPz9be898Pr2W+ucY
         +NtKqXN7gyB8jpNfWopph8erfWg4OYMNEK52/jLmcsMnvvUgcTSCxVlIzvTQozRfWrd7
         ERCkfV1Ai2m2qfIV6deNzFxA5xNFnx3cTLt851IO+7zM9m6o0mAmBdFVV3ZMMyGJmEMQ
         pc7Q==
X-Forwarded-Encrypted: i=1; AL+hErHPRgs5MSAeK8yM3YaGGPsUGw4bNtGWjwP7i5veIMo+lplHdNyEvMwKbH1Fd6m6BJYL/8D5hb668jJbBSbztNjY@vger.kernel.org
X-Gm-Message-State: AB4q+uHBAHUoU3oE1YlnL+JQcVRWm6AGBFqo3ECHSQu2joSGUztTdxCi
	0Vw4y2TH9qRi+LANnee1/50g4DaYuCTVUqy/6y2FiSYSVfSqHOx2BuMI
X-Gm-Gg: AZFdTZf0iaBFyfAPbQVYILMrszmpPy3neq+4xYulQJ1vigGblk1tUdgOJZqT9cDWs2r
	zrBEE5QhP3E2B7cjgy4JrDItTbyjFTNz0nghSms2NWAvh1CG2hjOMFigyuzqiz3S4hWs8yEwB0r
	xXnKCBbSqU6P8587MvZWEaklSfJ2v8/a4HvXGSm8mVj0GRmhX2upTVUexM2wVb9HyxK/t7v8jUX
	3ZJWcYpfhlm9D3bdLS9dymm46FVHIUs3XaYEsrZFZr2SoVsIeAf5RnkpfFpUm+0lVGn/voCQN9L
	Q4GUqC/Iqw+WE7uuPUxvw27bKNqc9xaSOUafdZ7NZXHNtoPzfpAGImZXC0o+0fv1FK9YWZhJL0l
	jZu/BQffkCfabB5/4RpM1bVbsPqbjuURNzJkbcrpKyhk/wkmCAdziiwjoLQRW8NT1hcIbkf0fSJ
	SlNm761d38397OUwMgwDbxhFp/PtfKrGT5olhjT45i2b7OL7mplbKC9UAhL3IRV6n3bqkgvCCmv
	4YSEgaXNB+zFZrFmo9JZKwOUnQgSEStesmGrYVmm19sCncufFq+ihHlXkbf57zA7jQmvkK4HeRn
	W7l7Pl5C81RIACn562FCkuAV97rqECMu8vNcfAvQAWm9k+mSz2EQnnPOdZ8gE+U8YX0KsYbKHSq
	k84uCAd52
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id 5a478bee46e88-38b279310f1mr3863801eec.9.1797962638202;
        Tue, 22 Dec 2026 10:03:58 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm36768342eec.19.2026.12.22.10.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:57 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 5/6] perf unwind: Find separate debug info without loading symbols
Date: Tue, 22 Dec 2026 18:03:50 +0000
Message-ID: <29d066e8-31a7-4e29-a6ad-3dc98713e3f0@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

Libdw currently relies on symbol loading to identify a separate
debug file. If a library's unwind tables live only in such a file,
skipping symbol loading can stop the unwind at that library and
cause build-id marking to miss binaries higher up the callchain.

Use perf's existing debug info search when symbol loading has not
already found a file. This lets libdw keep unwinding through split
debug files when the caller only needs mappings, not function names.

The search can retry a missing path under the recorded process's root.
If that path names a pipe, opening it to inspect the file can block
waiting for a writer while perf holds the DSO lock. That risk already
exists for callers of the lookup; using it from libdw brings it into
the unwind path used by build-id marking. Reject non-regular files
after resolving the fallback path, before trying to open them.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/util/dso.c          |  4 ++++
 tools/perf/util/unwind-libdw.c | 21 ++++++++++++++++-----
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index bf0e96c23cac..9103edb2e206 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -624,6 +624,10 @@ char *dso__get_filename(struct dso *dso, const char *root_dir, bool *decomp,
 
 		free(name);
 		name = new_name;
+
+		/* Opening a FIFO could hang perf with the DSO lock held. */
+		if (!is_regular_file(name))
+			goto out;
 	}
 
 	if (dso__needs_decompress(dso)) {
diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libdw.c
index d49901b1571e..f9328dbf9da0 100644
--- a/tools/perf/util/unwind-libdw.c
+++ b/tools/perf/util/unwind-libdw.c
@@ -42,13 +42,24 @@ static int __find_debuginfo(Dwfl_Module *mod __maybe_unused, void **userdata,
 			    const char *file_name, const char *debuglink_file __maybe_unused,
 			    GElf_Word debuglink_crc __maybe_unused, char **debuginfo_file_name)
 {
-	const struct dso *dso = *userdata;
+	struct dso *dso = *userdata;
+	const char *debuginfo;
+	char *path = NULL;
+	bool decomp = false;
 
 	assert(dso);
-	mutex_lock(dso__lock((struct dso *)dso));
-	if (dso__symsrc_filename(dso) && strcmp(file_name, dso__symsrc_filename(dso)))
-		*debuginfo_file_name = strdup(dso__symsrc_filename(dso));
-	mutex_unlock(dso__lock((struct dso *)dso));
+	mutex_lock(dso__lock(dso));
+	debuginfo = dso__symsrc_filename(dso);
+	/* Unwind tables may be needed before symbol loading picks a file. */
+	if (!debuginfo) {
+		dso__find_dbginfo_type(dso);
+		path = dso__get_filename(dso, "", &decomp, dso__dbginfo_type(dso));
+		debuginfo = path;
+	}
+	if (debuginfo && strcmp(file_name, debuginfo))
+		*debuginfo_file_name = strdup(debuginfo);
+	dso__put_filename(dso, path, decomp);
+	mutex_unlock(dso__lock(dso));
 	return -1;
 }
 
-- 
2.53.1-Meta

